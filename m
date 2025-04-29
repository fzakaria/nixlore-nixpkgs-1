From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grabserial: 2.0.2 -> 2.1.8
Date: Tue, 29 Apr 2025 04:14:39 +0000
Message-ID: <402725.patch.9cbe65e9db6c@nixpkgs.nixlore.dev>
In-Reply-To: <402725@nixpkgs.nixlore.dev>
References: <402725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402725/commits/9cbe65e9db6c2bbb9d7c3b8d24ee00fe1e7dae5a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tbird20d/grabserial/compare/v2.0.2...v2.1.8
---
 pkgs/by-name/gr/grabserial/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/grabserial/package.nix b/pkgs/by-name/gr/grabserial/package.nix
index 72ccf1499dbb..5bca0b56c3df 100644
--- a/pkgs/by-name/gr/grabserial/package.nix
+++ b/pkgs/by-name/gr/grabserial/package.nix
@@ -6,26 +6,26 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "grabserial";
-  version = "2.0.2";
+  version = "2.1.8";
 
   src = fetchFromGitHub {
     owner = "tbird20d";
     repo = "grabserial";
-    rev = "v${version}";
-    sha256 = "0ryk4w8q6zfmia71nwnk5b7xaxw0sf45dw9q50xp7k76i3k5f9f3";
+    tag = "v${version}";
+    hash = "sha256-XHI5r4OkJUtMuH83jKvNttEpKpqARjxj9SDLzhSPxSc=";
   };
 
-  propagatedBuildInputs = [ python3Packages.pyserial ];
+  dependencies = [ python3Packages.pyserial ];
 
   # no usable tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Python based serial dump and timing program";
     mainProgram = "grabserial";
     homepage = "https://github.com/tbird20d/grabserial";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ vmandela ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ vmandela ];
+    platforms = lib.platforms.linux;
   };
 }
