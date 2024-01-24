From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logrotate: disable acl on non-Linux platforms
Date: Wed, 24 Jan 2024 11:24:37 +0000
Message-ID: <283483.patch.7096d05302ef@nixpkgs.nixlore.dev>
In-Reply-To: <283483@nixpkgs.nixlore.dev>
References: <283483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283483/commits/7096d05302ef3d67dc4132d74d109001297452e9
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running `nix build nixpkgs#logrotate` on Darwin fails, because
it tries to build `acl`, which is a Linux-only package - since it's an
optional dependency, let's disable it on non-Linux platforms.
---
 pkgs/by-name/lo/logrotate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logrotate/package.nix b/pkgs/by-name/lo/logrotate/package.nix
index d25f0dd7168b..6ff2a178fa10 100644
--- a/pkgs/by-name/lo/logrotate/package.nix
+++ b/pkgs/by-name/lo/logrotate/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, gzip, popt, autoreconfHook
-, aclSupport ? true, acl
+, aclSupport ? stdenv.isLinux, acl
 , nixosTests
 }:
 
