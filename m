From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runmd: init at 1.4.1
Date: Wed, 09 Apr 2025 17:37:40 +0000
Message-ID: <397425.patch.1d020b221ec2@nixpkgs.nixlore.dev>
In-Reply-To: <397425@nixpkgs.nixlore.dev>
References: <397425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397425/commits/1d020b221ec22327751c809f246fbf584cb9bd4c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runmd/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ru/runmd/package.nix

diff --git a/pkgs/by-name/ru/runmd/package.nix b/pkgs/by-name/ru/runmd/package.nix
new file mode 100644
index 000000000000..3e67dc4d0fb7
--- /dev/null
+++ b/pkgs/by-name/ru/runmd/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "runmd";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "broofa";
+    repo = "runmd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NaHBoRp6VuQwobpew7b1us8t2vbVPR4OLe3p3suykOw=";
+  };
+
+  npmDepsHash = "sha256-0djcoEq1O6zubD8OTFNE0BrOebSiw4JAXxa6flbHLb0=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Executable markdown files";
+    homepage = "https://github.com/broofa/runmd";
+    changelog = "https://github.com/broofa/runmd/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "runmd";
+    platforms = lib.platforms.all;
+  };
+})
