From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alot: v0.10 -> v0.11
Date: Thu, 05 Sep 2024 16:31:06 +0000
Message-ID: <339844.patch.53f3f689bea6@nixpkgs.nixlore.dev>
In-Reply-To: <339844@nixpkgs.nixlore.dev>
References: <339844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339844/commits/53f3f689bea6a05c8aa1c04ab5177c2f5488913a
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notable changes:
- the project moved from `setup.py` to `pyproject`
- `setuptools-scm` was introduced as a build dependency
- `notmuch` is now used in the unittests
---
 .../networking/mailreaders/alot/default.nix         | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
index 9fb1732c788b..97fa3a8f8618 100644
--- a/pkgs/applications/networking/mailreaders/alot/default.nix
+++ b/pkgs/applications/networking/mailreaders/alot/default.nix
@@ -5,12 +5,14 @@
 , gnupg
 , gawk
 , procps
+, notmuch
 , withManpage ? false
 }:
 
 with python311.pkgs; buildPythonApplication rec {
   pname = "alot";
-  version = "0.10";
+  version = "0.11";
+  pyproject = true;
 
   outputs = [
     "out"
@@ -23,8 +25,8 @@ with python311.pkgs; buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "pazz";
     repo = "alot";
-    rev = version;
-    sha256 = "sha256-1reAq8X9VwaaZDY5UfvcFzHDKd71J88CqJgH3+ANjis=";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-mXaRzl7260uxio/BQ36BCBxgKhl1r0Rc6PwFZA8qNqc=";
   };
 
   postPatch = ''
@@ -32,7 +34,9 @@ with python311.pkgs; buildPythonApplication rec {
       --replace /usr/share "$out/share"
   '';
 
-  nativeBuildInputs = lib.optional withManpage sphinx;
+  nativeBuildInputs = [
+    setuptools-scm
+  ] ++ lib.optional withManpage sphinx;
 
   propagatedBuildInputs = [
     configobj
@@ -53,6 +57,7 @@ with python311.pkgs; buildPythonApplication rec {
     mock
     procps
     pytestCheckHook
+    notmuch
   ];
 
   postBuild = lib.optionalString withManpage [
