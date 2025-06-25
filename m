From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-hifi: meta: platforms: only x86_64-linux is supported
Date: Wed, 25 Jun 2025 03:23:01 +0000
Message-ID: <419763.patch.1bd9fe3c1670@nixpkgs.nixlore.dev>
In-Reply-To: <419763@nixpkgs.nixlore.dev>
References: <419763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419763/commits/1bd9fe3c16702a191d2ef65ba55f332480260f15
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`castlabs-electron` doesn't have a distribution for `aarch64-linux`.
See: <https://github.com/castlabs/electron-releases/issues/198>

Closes #419758
---
 pkgs/by-name/ti/tidal-hifi/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index c7314ecfa706..b2eac7071929 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -198,7 +198,9 @@ buildNpmPackage {
       qbit
       spikespaz
     ];
-    platforms = lib.platforms.linux;
+    # `castlabs-electron` doesn't have a distribution for `aarch64-linux`.
+    # See: <https://github.com/castlabs/electron-releases/issues/198>
+    platforms = [ "x86_64-linux" ];
     mainProgram = "tidal-hifi";
   };
 }
