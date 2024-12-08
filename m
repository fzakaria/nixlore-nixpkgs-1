From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runescape: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:47 +0000
Message-ID: <363179.patch.ccca426d0781@nixpkgs.nixlore.dev>
In-Reply-To: <363179@nixpkgs.nixlore.dev>
References: <363179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363179/commits/ccca426d0781714ce6ff084da415c0e186fa655a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runescape/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index 700003f640b0..00296f7f9fac 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -112,7 +112,8 @@ in
   * FHS simulates a classic linux shell
   */
   buildFHSEnv {
-    name = "RuneScape";
+    pname = "RuneScape";
+    inherit (runescape) version;
     targetPkgs = pkgs: [
       runescape
       cairo
