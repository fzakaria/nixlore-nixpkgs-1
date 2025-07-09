From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] procfd: init at 1.1.0
Date: Wed, 09 Jul 2025 12:42:33 +0000
Message-ID: <423769.patch.2d3594f389f9@nixpkgs.nixlore.dev>
In-Reply-To: <423769@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769/commits/2d3594f389f92ad75046f241f2d33e0ed35a5c08
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/procfd/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/procfd/package.nix

diff --git a/pkgs/by-name/pr/procfd/package.nix b/pkgs/by-name/pr/procfd/package.nix
new file mode 100644
index 000000000000..53f12202e087
--- /dev/null
+++ b/pkgs/by-name/pr/procfd/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "procfd";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "deshaw";
+    repo = "procfd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M2VFy7WqvoxgzEpS0qd7nGLRt2pKGZlfU9uUHlwDC7Y=";
+  };
+
+  cargoHash = "sha256-YmUzcJ8SM3iwjeDZXWBrDcT793ZyF6QdwxuYDh69xZw=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Linux lsof replacement to list open file descriptors for processes";
+    homepage = "https://github.com/deshaw/procfd";
+    license = lib.licenses.bsd3;
+    mainProgram = "procfd";
+    platforms = lib.platforms.linux;
+    teams = with lib.teams; [ deshaw ];
+  };
+})
