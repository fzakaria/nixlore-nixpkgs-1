From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbomnix: 1.6.1 -> 1.7.0
Date: Mon, 18 Nov 2024 08:49:57 +0000
Message-ID: <356901.patch.492845060d1c@nixpkgs.nixlore.dev>
In-Reply-To: <356901@nixpkgs.nixlore.dev>
References: <356901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356901/commits/492845060d1ca4a0f34cf730529882d506a231aa
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/tools/security/sbomnix/default.nix | 29 +++++++++++++------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
index d4ce0c4feaec..7370854f9f60 100644
--- a/pkgs/tools/security/sbomnix/default.nix
+++ b/pkgs/tools/security/sbomnix/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, git
 , grype
 , nix
 , nix-visualize
@@ -9,6 +10,7 @@
   beautifulsoup4
 , colorlog
 , dfdiskcache
+, filelock
 , graphviz
 , numpy
 , packageurl-python
@@ -26,14 +28,14 @@
 
 python.pkgs.buildPythonApplication rec {
   pname = "sbomnix";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiiuae";
     repo = "sbomnix";
     rev = "refs/tags/v${version}";
-    hash = "sha256-kPjCK9NEs3D0qFsSSVX6MYGKbwqeij0svTfzz5JC4qM=";
+    hash = "sha256-n5nK9fqgAC10jU9BcO+EEVrSD0YEr/hp6XDcTqVrvP8=";
 
     # Remove documentation as it contains references to nix store
     postFetch = ''
@@ -42,18 +44,16 @@ python.pkgs.buildPythonApplication rec {
     '';
   };
 
-  postInstall = ''
-    wrapProgram $out/bin/sbomnix \
-      --prefix PATH : ${lib.makeBinPath [nix graphviz]}
-    wrapProgram $out/bin/nixgraph \
-      --prefix PATH : ${lib.makeBinPath [nix graphviz]}
-    wrapProgram $out/bin/vulnxscan \
-      --prefix PATH : ${lib.makeBinPath [grype nix vulnix]}
-    wrapProgram $out/bin/nix_outdated \
-      --prefix PATH : ${lib.makeBinPath [nix-visualize]}
-    wrapProgram $out/bin/provenance \
-      --prefix PATH : ${lib.makeBinPath [nix]}
-  '';
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [
+      git
+      nix
+      graphviz
+      nix-visualize
+      vulnix
+      grype
+    ]}"
+  ];
 
   nativeBuildInputs = [ setuptools ];
 
@@ -62,6 +62,7 @@ python.pkgs.buildPythonApplication rec {
     colorlog
     dfdiskcache
     graphviz
+    filelock
     numpy
     packageurl-python
     packaging
