From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] librecast: add updateScript
Date: Mon, 07 Jul 2025 13:21:16 +0000
Message-ID: <423201.patch.983dbfe7cd79@nixpkgs.nixlore.dev>
In-Reply-To: <423201@nixpkgs.nixlore.dev>
References: <423201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423201/commits/983dbfe7cd791f7f786b83fc55dc27118912135b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab6afb77ba198cf90543ed6b0f65c93a2d6c362e)
---
 pkgs/by-name/li/librecast/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librecast/package.nix b/pkgs/by-name/li/librecast/package.nix
index def763fcccaf..12ef09231727 100644
--- a/pkgs/by-name/li/librecast/package.nix
+++ b/pkgs/by-name/li/librecast/package.nix
@@ -4,6 +4,7 @@
   lcrq,
   lib,
   libsodium,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "librecast";
@@ -22,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   installFlags = [ "PREFIX=$(out)" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://codeberg.org/librecast/librecast/src/tag/v${finalAttrs.version}/CHANGELOG.md";
     description = "IPv6 multicast library";
