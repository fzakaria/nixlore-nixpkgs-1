From: "Andrea Ghensi" <andrea.ghensi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidequest: fix gsettings schema missing on kde
Date: Sun, 28 Jul 2024 18:56:14 +0000
Message-ID: <330707.patch.a70552139f57@nixpkgs.nixlore.dev>
In-Reply-To: <330707@nixpkgs.nixlore.dev>
References: <330707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330707/commits/a70552139f570370bad29ddb74bb347ca027975f
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sidequest/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sidequest/default.nix b/pkgs/applications/misc/sidequest/default.nix
index c90a7116b6df..21bb2f7b1e62 100644
--- a/pkgs/applications/misc/sidequest/default.nix
+++ b/pkgs/applications/misc/sidequest/default.nix
@@ -25,6 +25,7 @@
 , icu
 , openssl
 , zlib
+, wrapGAppsHook
 }:
   let
     pname = "sidequest";
@@ -47,7 +48,7 @@
       };
       dontUnpack = true;
 
-      nativeBuildInputs = [ makeWrapper ];
+      nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
 
       installPhase = ''
         mkdir -p "$out/lib/SideQuest" "$out/bin"
