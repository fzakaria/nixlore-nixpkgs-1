From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-remote-hg: 1.0.3.2 -> 1.0.4
Date: Sat, 22 Feb 2025 02:07:30 +0000
Message-ID: <384117.patch.64623585113c@nixpkgs.nixlore.dev>
In-Reply-To: <384117@nixpkgs.nixlore.dev>
References: <384117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384117/commits/64623585113c9e1bcf7b7f9fbc9d7f10ee0962af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-remote-hg/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-remote-hg/package.nix b/pkgs/by-name/gi/git-remote-hg/package.nix
index 4a7435d7c294..bca9987b62b4 100644
--- a/pkgs/by-name/gi/git-remote-hg/package.nix
+++ b/pkgs/by-name/gi/git-remote-hg/package.nix
@@ -12,13 +12,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "git-remote-hg";
-  version = "1.0.3.2";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "mnauw";
     repo = "git-remote-hg";
-    rev = "v${version}";
-    sha256 = "0b5lfbrcrvzpz380817md00lbgy5yl4y76vs3vm0bpm5wmr7c027";
+    tag = "v${version}";
+    hash = "sha256-QlXi5LQAYMNCF7ZjQdJxwcjp3K51dGkHVnNw0pgArzg=";
   };
 
   nativeBuildInputs = [
@@ -29,17 +29,18 @@ python3Packages.buildPythonApplication rec {
     libxslt
     libxml2
   ];
-  propagatedBuildInputs = with python3Packages; [ mercurial ];
+
+  dependencies = with python3Packages; [ mercurial ];
 
   postInstall = ''
     make install-doc prefix=$out
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/mnauw/git-remote-hg";
     description = "Semi-official Mercurial bridge from Git project";
-    license = licenses.gpl2;
+    license = lib.licenses.gpl2;
     maintainers = [ ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
