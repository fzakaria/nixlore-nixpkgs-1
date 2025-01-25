From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webmetro: remove
Date: Sat, 25 Jan 2025 12:05:18 +0000
Message-ID: <376677.patch.956c52e5abe4@nixpkgs.nixlore.dev>
In-Reply-To: <376677@nixpkgs.nixlore.dev>
References: <376677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376677/commits/956c52e5abe4492704a276590c2ee5be51c5d63b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 years since the last upstream commit.
---
 pkgs/by-name/we/webmetro/package.nix | 34 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/we/webmetro/package.nix

diff --git a/pkgs/by-name/we/webmetro/package.nix b/pkgs/by-name/we/webmetro/package.nix
deleted file mode 100644
index 12c60fe28050..000000000000
--- a/pkgs/by-name/we/webmetro/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "webmetro";
-  version = "unstable-20180426";
-
-  src = fetchFromGitHub {
-    owner = "Tangent128";
-    repo = pname;
-    rev = "4f6cc00fe647bd311d00a8a4cb53ab08f20a04f9";
-    sha256 = "1n2c7ygs8qsd5zgii6fqqcwg427bsij082bg4ijnzkq5630dx651";
-  };
-
-  cargoHash = "sha256-6LfJ5rI7Y+ziEIMxPpKxOS+VSrKuKohEcqIK7xdKhNg=";
-
-  meta = with lib; {
-    description = "Simple relay server for broadcasting a WebM stream";
-    longDescription = ''
-      Webmetro is a simple relay server for broadcasting a WebM stream
-      from one uploader to many downloaders, via HTTP.
-      The initialization segment is remembered, so that viewers can join
-      mid-stream.  Cluster timestamps are rewritten to be monotonic, so multiple
-      (compatibly-encoded) webm files can be chained together without
-      clients needing to reconnect.
-    '';
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ leenaars ];
-    mainProgram = "webmetro";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c286843179d9..4375e581334a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1486,6 +1486,7 @@ mapAliases {
   ''; # Add 2023-07-29
   waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
   webkitgtk = lib.warnOnInstantiate "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;
+  webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wineWayland = wine-wayland;
   win-virtio = virtio-win; # Added 2023-10-17
