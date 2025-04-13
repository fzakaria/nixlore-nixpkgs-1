From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruxguitar: init at 0.6.2
Date: Sun, 13 Apr 2025 19:09:05 +0000
Message-ID: <398425.patch.94cdb1e55064@nixpkgs.nixlore.dev>
In-Reply-To: <398425@nixpkgs.nixlore.dev>
References: <398425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398425/commits/94cdb1e550640798405e405081a2a86036a6a097
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruxguitar/package.nix | 57 +++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ru/ruxguitar/package.nix

diff --git a/pkgs/by-name/ru/ruxguitar/package.nix b/pkgs/by-name/ru/ruxguitar/package.nix
new file mode 100644
index 000000000000..0360fd3f9995
--- /dev/null
+++ b/pkgs/by-name/ru/ruxguitar/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  pkg-config,
+  alsa-lib,
+  wayland,
+  libGL,
+  libxkbcommon,
+  libgcc,
+  nix-update-script,
+  autoPatchelfHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ruxguitar";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "agourlay";
+    repo = "ruxguitar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HQin+2dA9RP92PFUZsmsXCIufnbmnxjbmk3pLFaZwtk=";
+  };
+
+  cargoHash = "sha256-3w1HXNAxI81cZiGsG9L+rSIKb5liJvKjggpPY5KVhmM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    alsa-lib
+    libgcc
+  ];
+  runtimeDependencies = [
+    wayland
+    libGL
+    libxkbcommon
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "ruxguitar";
+    description = "Guitar Pro tablature player";
+    homepage = "https://github.com/agourlay/ruxguitar";
+    changelog = "https://github.com/agourlay/ruxguitar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
