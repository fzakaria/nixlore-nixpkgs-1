From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] hydra: disable nixpkgs-update
Date: Wed, 25 Dec 2024 02:04:29 +0000
Message-ID: <368048.patch.787d28c43d8f@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048/commits/787d28c43d8f1f73cb0e5637dc53d2e4fc30bc23
X-GitHub-Login: geodic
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
