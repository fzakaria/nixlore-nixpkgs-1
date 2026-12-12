From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] licensedigger: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:28:50 +0000
Message-ID: <601265.patch.8019af6018b7@nixpkgs.nixlore.dev>
In-Reply-To: <601265@nixpkgs.nixlore.dev>
References: <601265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601265/commits/8019af6018b74640bb3cbd36b2ec56f8e8ab0a78
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/licensedigger/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/licensedigger/package.nix b/pkgs/by-name/li/licensedigger/package.nix
index 296cf780454a..2da1f0c95397 100644
--- a/pkgs/by-name/li/licensedigger/package.nix
+++ b/pkgs/by-name/li/licensedigger/package.nix
@@ -18,13 +18,16 @@ stdenv.mkDerivation {
     hash = "sha256-IuH7K2Hhhdzw01fypiabv8/tClt+0rr4j94JAy8VKN4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     qt6.qtbase
   ];
 
