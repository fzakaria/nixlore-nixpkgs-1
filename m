From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] chromedriver,chromium: 122.0.6261.128 -> 123.0.6312.58
Date: Fri, 22 Mar 2024 01:17:32 +0000
Message-ID: <297543.c2014141156@nixpkgs.nixlore.dev>
In-Reply-To: <297543@nixpkgs.nixlore.dev>
References: <297543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297543#issuecomment-2014141156
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully using the following patch and #292779

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 438e142995ea..46f09f195972 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -66,6 +66,8 @@ let
         };
       });
       recompressTarball = callPackage ./recompress-tarball.nix { };
+      # nixpkgs stable's rustc is too old for chromium, so we use rustc from rustPackages_1_75 (instead of rustPackages_1_73)
+      buildPackages = buildPackages // { inherit (buildPackages.rustPackages_1_75) rustc; } ;
     });
 
     browser = callPackage ./browser.nix {

```
