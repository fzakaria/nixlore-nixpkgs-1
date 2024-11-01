From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootc: init at 1.1.0
Date: Fri, 01 Nov 2024 17:15:51 +0000
Message-ID: <352931.patch.3f9c147fde16@nixpkgs.nixlore.dev>
In-Reply-To: <352931@nixpkgs.nixlore.dev>
References: <352931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352931/commits/3f9c147fde164ec2583c70ea784fd92ec08f2341
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootc/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootc/package.nix

diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
new file mode 100644
index 000000000000..c1d496512b5a
--- /dev/null
+++ b/pkgs/by-name/bo/bootc/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libz,
+  zstd,
+  pkg-config,
+  openssl,
+  glib,
+  ostree,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bootc";
+  version = "1.1.0";
+  cargoHash = "sha256-2Ka3n6sT1RUlReNjtV6tMe4ow/M7DFNvWPZktwcEi/w=";
+  doInstallCheck = true;
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "bootc";
+    rev = "v${version}";
+    hash = "sha256-vsJwJHPE5Puv9xCnDRDtHzNuFj1U7s1HzZ2vQKTavhs=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libz
+    zstd
+    openssl
+    glib
+    ostree
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Boot and upgrade via container images";
+    homepage = "https://containers.github.io/bootc";
+    license = lib.licenses.mit;
+    mainProgram = "bootc";
+    maintainers = with lib.maintainers; [ thesola10 ];
+    platforms = lib.platforms.linux;
+  };
+}
