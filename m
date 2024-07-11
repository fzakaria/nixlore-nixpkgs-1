From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-sdk_7: mark as insecure due to support ending
Date: Thu, 11 Jul 2024 00:01:32 +0000
Message-ID: <326218.patch.8fa77989d10c@nixpkgs.nixlore.dev>
In-Reply-To: <326218@nixpkgs.nixlore.dev>
References: <326218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326218/commits/8fa77989d10c8823a2f9511dc2349a20a089daa4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 2bbd36f57ea8..d0a63a5d3770 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -16,7 +16,15 @@ let
 
   ## Files in versions/ are generated automatically by update.sh ##
   dotnet_6_0 = import ./versions/6.0.nix buildAttrs;
-  dotnet_7_0 = import ./versions/7.0.nix buildAttrs;
+  dotnet_7_0 = lib.mapAttrs
+    (n: v: if lib.isDerivation v then v.overrideAttrs (old: {
+      meta = old.meta // {
+        knownVulnerabilities = [
+          ".NET 7 is unsupported since 2024-05-14 (https://endoflife.date/dotnet)"
+        ];
+      };
+    }) else v)
+    (import ./versions/7.0.nix buildAttrs);
   dotnet_8_0 = import ./versions/8.0.nix buildAttrs;
   dotnet_9_0 = import ./versions/9.0.nix buildAttrs;
 
