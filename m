From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] csharprepl: remove `with lib;` from `meta`
Date: Fri, 08 Nov 2024 17:43:33 +0000
Message-ID: <354549.patch.dcd2da36a7ab@nixpkgs.nixlore.dev>
In-Reply-To: <354549@nixpkgs.nixlore.dev>
References: <354549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354549/commits/dcd2da36a7abe85984d192fdef35dd566a13a44f
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharprepl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
index 38eff7c7add8..1279ccec03e8 100644
--- a/pkgs/by-name/cs/csharprepl/package.nix
+++ b/pkgs/by-name/cs/csharprepl/package.nix
@@ -14,13 +14,13 @@ buildDotnetGlobalTool {
 
   nugetHash = "sha256-VkZGnfD8p6oAJ7i9tlfwJfmKfZBHJU7Wdq+K4YjPoRs=";
 
-  meta = with lib; {
+  meta = {
     description = "C# REPL with syntax highlighting";
     homepage = "https://fuqua.io/CSharpRepl";
     changelog = "https://github.com/waf/CSharpRepl/blob/main/CHANGELOG.md";
-    license = licenses.mpl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ donteatoreo ];
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ donteatoreo ];
     mainProgram = "csharprepl";
   };
 }
