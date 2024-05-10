From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] flutter: fix native builds
Date: Fri, 10 May 2024 16:19:51 +0000
Message-ID: <310630.patch.c6cf22ed172b@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/c6cf22ed172ba05afef107d3b0f9ef2b6bec38a6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index a249236c9d21..fd5dd9220b4f 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -43,7 +43,7 @@ let
               sha256 = dartHash.aarch64-darwin;
             };
           };
-        }; in dart.override dartOverride // { __spliced = lib.mapAttrs (_: dart: dart.override dartOverride) dart.__spliced; };
+        }; in dart.override dartOverride // (lib.optionalAttrs (dart ? __spliced) { __spliced = lib.mapAttrs (_: dart: dart.override dartOverride) dart.__spliced; });
         src = fetchFromGitHub {
           owner = "flutter";
           repo = "flutter";
