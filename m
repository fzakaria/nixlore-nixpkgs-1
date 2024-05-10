From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] hare: add comments regarding `env.LOCALVER`
Date: Fri, 10 May 2024 21:54:21 +0000
Message-ID: <310688.patch.a8919983a87e@nixpkgs.nixlore.dev>
In-Reply-To: <310688@nixpkgs.nixlore.dev>
References: <310688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310688/commits/a8919983a87e178d717a388d94b6959822d7b2c2
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hare/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 3e6bfa988f31..9c41677dd092 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -147,7 +147,10 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   # Append the distribution name to the version
-  env.LOCALVER = "nixpkgs";
+  # It doesn't work right, now, hence, setting `VERSION` in `makeFlags`, but it seems it will be
+  # fixed on 0.24.1. See here:
+  # https://lists.sr.ht/~sircmpwn/hare-users/%3Cb7cd9c94d2132c62940818089ae5afa2@onemoresuza.mailer.me%3E
+  # env.LOCALVER = "nixpkgs";
 
   strictDeps = true;
 
