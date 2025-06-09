From: "Asier Armenteros" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psudohash: 1.0.2 -> 1.1.0
Date: Mon, 09 Jun 2025 10:30:46 +0000
Message-ID: <415257.patch.42680527c075@nixpkgs.nixlore.dev>
In-Reply-To: <415257@nixpkgs.nixlore.dev>
References: <415257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415257/commits/42680527c075f0650e43521633fb4f412b3f6bc9
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psudohash/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ps/psudohash/package.nix b/pkgs/by-name/ps/psudohash/package.nix
index d373f631ad54..e8ca15edd221 100644
--- a/pkgs/by-name/ps/psudohash/package.nix
+++ b/pkgs/by-name/ps/psudohash/package.nix
@@ -1,22 +1,24 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
-  python3,
+  python3Packages,
 }:
 
-stdenv.mkDerivation rec {
+python3Packages.buildPythonApplication rec {
   pname = "psudohash";
-  version = "1.0.2";
+  version = "1.1.0";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "t3l3machus";
     repo = "psudohash";
     tag = "v${version}";
-    hash = "sha256-l/Rp9405Wf6vh85PFrRTtTLJE7GPODowseNqEw42J18=";
+    hash = "sha256-I/vHQraGmIWmx/v+szL5ZQJpjkSBaCpEx0r4Mc6FgKA=";
   };
 
-  buildInputs = [ python3 ];
+  dependencies = with python3Packages; [
+    tqdm
+  ];
 
   installPhase = ''
     runHook preInstall
