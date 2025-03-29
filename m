From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] landrun: init at 0.1.12
Date: Sat, 29 Mar 2025 16:13:21 +0000
Message-ID: <394360.patch.5e2bda2a4b9b@nixpkgs.nixlore.dev>
In-Reply-To: <394360@nixpkgs.nixlore.dev>
References: <394360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394360/commits/5e2bda2a4b9b1de97cfaa0ab421214c9e6531c53
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/landrun/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/la/landrun/package.nix

diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
new file mode 100644
index 000000000000..29d2d10823f9
--- /dev/null
+++ b/pkgs/by-name/la/landrun/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  ...
+}:
+buildGoModule (finalAttrs: {
+  pname = "landlock";
+  version = "0.1.12";
+
+  src = fetchFromGitHub {
+    owner = "Zouuup";
+    repo = "landrun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6xwE733N7mNSs8TfPOFFJkwdiOuqojL+XmDAOlDgMY=";
+  };
+
+  vendorHash = "sha256-Bs5b5w0mQj1MyT2ctJ7V38Dy60moB36+T8TFH38FA08=";
+
+  meta = {
+    description = "Lightweight, secure sandbox for running Linux processes using Landlock";
+    changelog = "https://github.com/Zouuup/landrun/releases";
+    homepage = "https://github.com/Zouuup/landrun";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.luftmensch-luftmensch ];
+    mainProgram = "landlock";
+  };
+})
