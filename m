From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: remove ? null from packages
Date: Tue, 26 Nov 2024 12:39:03 +0000
Message-ID: <359273.patch.b683d9035507@nixpkgs.nixlore.dev>
In-Reply-To: <359273@nixpkgs.nixlore.dev>
References: <359273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359273/commits/b683d90355077b91d6b5509cc1220c0ab399e250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are bool flags to enable/disable certain features and overriding
packages with null is a hack which should not be used.
---
 pkgs/by-name/mu/mutt/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index c45ff30e54d4..8cf62ff05dae 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, fetchpatch, ncurses, which, perl
-, gdbm ? null
-, openssl ? null
-, cyrus_sasl ? null
-, gnupg ? null
-, gpgme ? null
-, libkrb5 ? null
+, gdbm
+, openssl
+, cyrus_sasl
+, gnupg
+, gpgme
+, libkrb5
 , headerCache  ? true
 , sslSupport   ? true
 , saslSupport  ? true
