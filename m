From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] dotnet: fix nixfmt
Date: Sat, 12 Oct 2024 11:11:30 +0000
Message-ID: <348077.patch.866c50579ceb@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077/commits/866c50579ceb27c619ff4b82223590c3dbc5c8f8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/vmr.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 2c95d7d6ee6b..e111d1a8dbc2 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -138,11 +138,13 @@ stdenv.mkDerivation rec {
                        (global-name "com.apple.system.opendirectoryd.membership"))
   '';
 
-  patches = lib.optionals (lib.versionAtLeast version "9") [
-    ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
-  ] ++ lib.optionals (lib.versionOlder version "9") [
-    ./fix-aspnetcore-portable-build.patch
-  ];
+  patches =
+    lib.optionals (lib.versionAtLeast version "9") [
+      ./UpdateNuGetConfigPackageSourcesMappings-don-t-add-em.patch
+    ]
+    ++ lib.optionals (lib.versionOlder version "9") [
+      ./fix-aspnetcore-portable-build.patch
+    ];
 
   postPatch =
     ''
