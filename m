From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: disable nixpkgs-update
Date: Mon, 14 Jul 2025 02:34:11 +0000
Message-ID: <424976.patch.2e51e5ddd082@nixpkgs.nixlore.dev>
In-Reply-To: <424976@nixpkgs.nixlore.dev>
References: <424976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424976/commits/2e51e5ddd082de9a964d8ef491988aa487c54bec
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prevent the bot from sending PRs where the only upstream change is a flake.lock update
---
 pkgs/by-name/hy/hydra/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 3feeeed41fb1..1e5c1d91ab9b 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -131,6 +131,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
   version = "0-unstable-2025-06-15";
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "NixOS";
