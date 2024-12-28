From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.16.0 -> 4.17.0
Date: Sat, 28 Dec 2024 21:48:23 +0000
Message-ID: <368930.patch.5530826d219a@nixpkgs.nixlore.dev>
In-Reply-To: <368930@nixpkgs.nixlore.dev>
References: <368930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368930/commits/5530826d219a247d4d1850728f3851a259010449
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/shadow-maint/shadow/releases/tag/4.17.0
---
 pkgs/by-name/sh/shadow/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 803376c2b3e7..7ae42f4015cb 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -18,13 +18,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "shadow";
-  version = "4.16.0";
+  version = "4.17.0";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = pname;
     rev = version;
-    hash = "sha256-GAwwpyIN5qWSIapjGFfOxPbOx5G6//fEbTpPmkXh6uA=";
+    hash = "sha256-/Uqxs8tCmMOH/EoBBhDUplugAbPE/PKc+3misu+lmX8=";
   };
 
   outputs = [ "out" "su" "dev" "man" ];
@@ -77,10 +77,6 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    # Don't install ‘groups’, since coreutils already provides it.
-    rm $out/bin/groups
-    rm $man/share/man/man1/groups.*
-
     # Move the su binary into the su package
     mkdir -p $su/bin
     mv $out/bin/su $su/bin
