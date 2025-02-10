From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.stdenv: use lib.warnOnInstantiate
Date: Mon, 10 Feb 2025 17:59:15 +0000
Message-ID: <380958.patch.439f4586eb09@nixpkgs.nixlore.dev>
In-Reply-To: <380958@nixpkgs.nixlore.dev>
References: <380958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380958/commits/439f4586eb094614908d0b906ffcba711480d227
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 237a4757afb3..f2c74f1c7c4f 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -127,5 +127,5 @@ makeScopeWithSplicing' {
   });
 } // lib.optionalAttrs config.allowAliases {
   # when removing, don't forget to remove a workaround in `pkgs/kde/default.nix`
-  stdenv = lib.warn "qt6Packages.stdenv is deprecated. Use stdenv instead." stdenv; # Added for 25.05
+  stdenv = lib.warnOnInstantiate "qt6Packages.stdenv is deprecated. Use stdenv instead." stdenv; # Added for 25.05
 }
