From: "mcmah309" <dillonmcmahon79@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] containeryard: init at 0.3.12
Date: Mon, 06 Jan 2025 20:26:07 +0000
Message-ID: <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
In-Reply-To: <371544@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544/commits/f9e63804f2a59d84e3a1c3cf7dc7781ed95b2aa7
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containeryard/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/co/containeryard/package.nix

diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
new file mode 100644
index 000000000000..f5374f6c69e8
--- /dev/null
+++ b/pkgs/by-name/co/containeryard/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "containeryard";
+  version = "0.3.12";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mcmah309";
+    repo = "containeryard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jXjr8y8QorpFamLIFVb3vJMH0FUrk2jZraxKtgdLev4=";
+  };
+
+  cargoHash = "sha256-VbIY7SF8imVTEGbQT2QI+lbPtkbfbGXJZVukVQvHX+E=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Declarative, reproducible, and reusable decentralized approach for defining containers";
+    homepage = "https://github.com/mcmah309/containeryard";
+    changelog = "https://github.com/mcmah309/containeryard/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.mcmah309 ];
+    mainProgram = "yard";
+  };
+})
