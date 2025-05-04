From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otfcc: mark as broken
Date: Sun, 04 May 2025 19:37:45 +0000
Message-ID: <404195.patch.b6716b47a7cd@nixpkgs.nixlore.dev>
In-Reply-To: <404195@nixpkgs.nixlore.dev>
References: <404195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404195/commits/b6716b47a7cdc71aaf6740fd25cd48595eb6f655
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otfcc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ot/otfcc/package.nix b/pkgs/by-name/ot/otfcc/package.nix
index 820df7dac464..a5a8478867b8 100644
--- a/pkgs/by-name/ot/otfcc/package.nix
+++ b/pkgs/by-name/ot/otfcc/package.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
   pname = "otfcc";
   version = "0.10.4";
 
+  # archived by the owner on Jun 3, 2022. No viable forks.
   src = fetchFromGitHub {
     owner = "caryll";
     repo = "otfcc";
@@ -38,6 +39,11 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ ttuegel ];
+    # Build fails on all platforms with
+    #        > configure flags: gmake
+    #   > ** Warning: action 'xcode4' sets 'os' field, which is deprecated, use 'targetos' instead.
+    #   > Error: invalid value 'StaticRuntime' for flags
+    broken = true;
   };
 
 }
