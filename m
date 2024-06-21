From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.systems: Default `useLLVM` to true with OpenBSD too
Date: Fri, 21 Jun 2024 01:10:35 +0000
Message-ID: <321382.patch.82ef0d2d7aba@nixpkgs.nixlore.dev>
In-Reply-To: <321382@nixpkgs.nixlore.dev>
References: <321382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321382/commits/82ef0d2d7aba4a14d5096f185b0ba73a4a302901
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just FreeBSD.

(cherry picked from commit bab20def476ecc8d7bc46122affd1712fc0fcb35)
---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d37ff720edce..0981122388bb 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -81,7 +81,7 @@ let
         && final.parsed.kernel == platform.parsed.kernel;
       isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
       # Derived meta-data
-      useLLVM = final.isFreeBSD;
+      useLLVM = final.isFreeBSD || final.isOpenBSD;
 
       libc =
         /**/ if final.isDarwin              then "libSystem"
