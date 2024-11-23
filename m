From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] retroarch-free: init
Date: Sat, 23 Nov 2024 11:44:58 +0000
Message-ID: <358405.patch.e981e0a249b3@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/e981e0a249b35f5a49b16a506505673c93b484c4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cd47254f462..a5acdd543e50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1458,10 +1458,24 @@ with pkgs;
 
   retroarch = retroarch-bare.wrapper { };
 
+  # includes only cores for platform with free licenses
+  retroarch-free = retroarch.withCores (
+    cores:
+      builtins.filter
+        (c:
+          (c ? libretroCore)
+          && (lib.meta.availableOn stdenv.hostPlatform c)
+          && (!c.meta.unfree))
+        (builtins.attrValues cores)
+  );
+
+  # includes all cores for platform (including ones with non-free licenses)
   retroarch-full = retroarch.withCores (
     cores:
       builtins.filter
-        (c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c))
+        (c:
+          (c ? libretroCore)
+          && (lib.meta.availableOn stdenv.hostPlatform c))
         (builtins.attrValues cores)
   );
 
