From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cinny-desktop: override cinny dependency with hashRouter
Date: Tue, 30 Jul 2024 12:23:44 +0000
Message-ID: <331078.patch.28f96d00d3c5@nixpkgs.nixlore.dev>
In-Reply-To: <331078@nixpkgs.nixlore.dev>
References: <331078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331078/commits/28f96d00d3c5d19d158a64e3ce1a609cd650c329
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinny-desktop/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 80d21e621e3b..82a34af864be 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -37,7 +37,11 @@ rustPlatform.buildRustPackage rec {
   postPatch = let
     cinny' =
       assert lib.assertMsg (cinny.version == version) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
-      cinny;
+      cinny.override {
+        conf = {
+          hashRouter.enabled = true;
+        };
+      };
   in ''
     substituteInPlace tauri.conf.json \
       --replace '"distDir": "../cinny/dist",' '"distDir": "${cinny'}",'
