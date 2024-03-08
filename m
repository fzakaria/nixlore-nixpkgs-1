From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] clarify the fixpoint concerns of `callPackage`
Date: Fri, 08 Mar 2024 02:45:48 +0000
Message-ID: <294194.patch.c8b07361f84b@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194/commits/c8b07361f84b43691111c46f54578888e14aa496
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c6ed3e3e25d4..cc923e9aaaf6 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -321,7 +321,12 @@ rec {
     2. `f` (`AttrSet -> AttrSet`)
 
        A function that takes an attribute set as returned by `makeScope newScope f` (a "scope") and returns any attribute set.
+
        This function is used to compute the fixpoint of the resulting scope using `callPackage`.
+       Its argument is the lazily evaluated reference to the value of that fixpoint, and is typically called `self` or `final`.
+
+       See [](#ex-makeScope) for how to use it.
+       See [](#sec-functions-library-fixedPoints) for details on fixpoint computation.
 
     # Output
 
