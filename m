From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mum: init at 0.5.1
Date: Thu, 20 Mar 2025 21:09:07 +0000
Message-ID: <391666.patch.381aa66c682e@nixpkgs.nixlore.dev>
In-Reply-To: <391666@nixpkgs.nixlore.dev>
References: <391666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391666/commits/381aa66c682ed747cff7d9f79bab923dd9ccbc9e
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mum/package.nix | 68 +++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/mu/mum/package.nix

diff --git a/pkgs/by-name/mu/mum/package.nix b/pkgs/by-name/mu/mum/package.nix
new file mode 100644
index 000000000000..0cc9ce86e3ab
--- /dev/null
+++ b/pkgs/by-name/mu/mum/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  gdk-pixbuf,
+  glib,
+  libnotify,
+  libopus,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+  installShellFiles,
+
+  withNotifications ? true,
+  withOgg ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mum";
+  version = "0.5.1";
+  src = fetchFromGitHub {
+    owner = "mum-rs";
+    repo = "mum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r2isuwXq79dOQQWB+CsofYCLQYu9VKm7kzoxw103YV4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ey3nT6vZ5YOZGk08HykK9RxI7li+Sz+sER3HioGSXP0=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gdk-pixbuf
+    glib
+    libopus
+    openssl
+  ] ++ lib.optional withNotifications libnotify;
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optional withNotifications "notifications" ++ lib.optional withOgg "ogg";
+
+  postInstall = ''
+    installManPage documentation/*.{1,5}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/mumctl";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Daemon/cli mumble client";
+    homepage = "https://github.com/mum-rs/mum";
+    changelog = "https://github.com/mum-rs/mum/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ lykos153 ];
+    license = lib.licenses.mit;
+  };
+})
