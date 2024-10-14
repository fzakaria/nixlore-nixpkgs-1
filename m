From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] imv: use replace-fail
Date: Mon, 14 Oct 2024 19:07:07 +0000
Message-ID: <348601.patch.af971aa847ba@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/af971aa847ba1c0e7f7d8fc125e772db531736fe
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/im/imv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 70a1eb09dd68..8908a987da4d 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -109,8 +109,8 @@ stdenv.mkDerivation rec {
     # so we have to fix those to the binaries we installed into the /nix/store
 
     substituteInPlace "$out/bin/imv" \
-      --replace "imv-wayland" "$out/bin/imv-wayland" \
-      --replace "imv-x11" "$out/bin/imv-x11"
+      --replace-fail "imv-wayland" "$out/bin/imv-wayland" \
+      --replace-fail "imv-x11" "$out/bin/imv-x11"
   '';
 
   doCheck = true;
