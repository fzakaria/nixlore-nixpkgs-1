From: "apt-install-coffee" <jordan.mccallum@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-coreutils: add feat_os_unix_musl for musl targets
Date: Thu, 14 Nov 2024 03:40:56 +0000
Message-ID: <355812.patch.70854a7e27f0@nixpkgs.nixlore.dev>
In-Reply-To: <355812@nixpkgs.nixlore.dev>
References: <355812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355812/commits/70854a7e27f0ef4c65c2dce819dc5a6c0f8fd236
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on musl targets is supported on uutils-coreutils, using
the "feat_os_unix_musl" feature, adding it to makeFlags fixes
an issue causing uutils build failure on musl targets.
---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index bc86e8166077..0eff20bd9846 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
       "INSTALLDIR_MAN=${placeholder "out"}/share/man/man1"
     ]
     ++ lib.optionals (prefix != null) [ "PROG_PREFIX=${prefix}" ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [ "EXES=feat_os_unix_musl" ]
     ++ lib.optionals buildMulticallBinary [ "MULTICALL=y" ];
 
   # too many impure/platform-dependent tests
