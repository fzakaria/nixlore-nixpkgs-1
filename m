From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.pkg-config.defaultPkgConfigPackages.wayland-scanner: fix the test
Date: Thu, 03 Oct 2024 06:20:16 +0000
Message-ID: <346086.patch.96cbd5b45398@nixpkgs.nixlore.dev>
In-Reply-To: <346086@nixpkgs.nixlore.dev>
References: <346086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346086/commits/96cbd5b453989e162ebdb806714a0b0100f9db9b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the test fails as https://hydra.nixos.org/build/271903139:

    ❌ pkg-config module wayland-scanner was not found
---
 pkgs/top-level/pkg-config/pkg-config-data.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 96561fc7b7da..4c2286a47e90 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -824,7 +824,7 @@
     },
     "wayland-scanner": {
       "attrPath": [
-        "wayland"
+        "wayland-scanner"
       ]
     },
     "wayland-server": {
