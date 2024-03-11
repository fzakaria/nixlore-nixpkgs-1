From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gauche: set meta.mainProgram to gosh
Date: Mon, 11 Mar 2024 21:56:59 +0000
Message-ID: <295132.patch.2233ed700b76@nixpkgs.nixlore.dev>
In-Reply-To: <295132@nixpkgs.nixlore.dev>
References: <295132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295132/commits/2233ed700b7655cdde8b5ccaa515fccbfbc7071e
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides multiple binaries, but `gosh' is the
interpreter which is actually used to run scheme scripts,
and so probably the one people think of when they say
"running Gauche Scheme".
---
 pkgs/development/interpreters/gauche/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/gauche/default.nix b/pkgs/development/interpreters/gauche/default.nix
index 301cd9db7830..aa58be639b9d 100644
--- a/pkgs/development/interpreters/gauche/default.nix
+++ b/pkgs/development/interpreters/gauche/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "R7RS Scheme scripting engine";
     homepage = "https://practical-scheme.net/gauche/";
+    mainProgram = "gosh";
     maintainers = with maintainers; [ mnacamura ];
     license = licenses.bsd3;
     platforms = platforms.unix;
