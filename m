From: "K.B.Dharun Krishna" <kbdharunkrishna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr: 3.3.0 -> 3.4.0, update build system to hatch
Date: Fri, 28 Mar 2025 15:53:52 +0000
Message-ID: <394037.patch.cd162fb5b3d6@nixpkgs.nixlore.dev>
In-Reply-To: <394037@nixpkgs.nixlore.dev>
References: <394037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394037/commits/cd162fb5b3d648d773c2e21ad3dce92d31a5cb48
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldr/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tl/tldr/package.nix b/pkgs/by-name/tl/tldr/package.nix
index ca3ec3a0db22..d41f6df68ba0 100644
--- a/pkgs/by-name/tl/tldr/package.nix
+++ b/pkgs/by-name/tl/tldr/package.nix
@@ -8,19 +8,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tldr";
-  version = "3.3.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tldr-pages";
     repo = "tldr-python-client";
     tag = version;
-    hash = "sha256-lc0Jen8vW4BNg784td1AZa2GTYvXC1d83FnAe5RZqpY=";
+    hash = "sha256-q+0tnqpfIlho++eaxgeybJQDU0Xzr5GQlFUQhhpMHiA=";
   };
 
   build-system = with python3Packages; [
-    setuptools
-    wheel
+    hatchling
   ];
 
   dependencies = with python3Packages; [
@@ -50,7 +49,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = {
-    description = "Simplified and community-driven man pages";
+    description = "Simplified and community-driven man pages.";
     longDescription = ''
       tldr pages gives common use cases for commands, so you don't need to hunt
       through a man page for the correct flags.
