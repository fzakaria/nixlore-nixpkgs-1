From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/modules: remove rec from internal module attribute
Date: Tue, 18 Mar 2025 12:31:47 +0000
Message-ID: <390952.patch.08522184ca25@nixpkgs.nixlore.dev>
In-Reply-To: <390952@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952/commits/08522184ca259a3783ce01d5375404c18263690b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 42da991934be..09e0b6873b98 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -129,10 +129,10 @@ let
       # When extended with extendModules or moduleType, a fresh instance of
       # this module is used, to avoid conflicts and allow chaining of
       # extendModules.
-      internalModule = rec {
+      internalModule = {
         _file = "lib/modules.nix";
 
-        key = _file;
+        key = "lib/modules.nix";
 
         options = {
           _module.args = mkOption {
