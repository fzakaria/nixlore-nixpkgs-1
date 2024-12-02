From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sile: set meta.broken on darwin
Date: Mon, 02 Dec 2024 07:23:24 +0000
Message-ID: <360997.patch.5ec39a21ecb2@nixpkgs.nixlore.dev>
In-Reply-To: <360997@nixpkgs.nixlore.dev>
References: <360997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360997/commits/5ec39a21ecb296ff6d8625c3e5d869d99b35fea4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 1a64d5981d20..4d9d8619952f 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -192,5 +192,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.mit;
     mainProgram = "sile";
+    # https://github.com/NixOS/nixpkgs/pull/355895#issuecomment-2510637906
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
