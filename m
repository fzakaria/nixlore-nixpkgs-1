From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] em100: Build and include makedpfw tool
Date: Thu, 28 Nov 2024 04:58:04 +0000
Message-ID: <359734.patch.c49e02474547@nixpkgs.nixlore.dev>
In-Reply-To: <359734@nixpkgs.nixlore.dev>
References: <359734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359734/commits/c49e02474547ac749080278a83ff4fac656ee2f6
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tool allows to produce a firmware update binary for the EM100.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/em/em100/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
index d8721a7b82b1..a57e322e338e 100644
--- a/pkgs/by-name/em/em100/package.nix
+++ b/pkgs/by-name/em/em100/package.nix
@@ -27,11 +27,13 @@ stdenv.mkDerivation rec {
 
   buildFlags = [
     "em100"
+    "makedpfw"
   ];
 
   installPhase = ''
     runHook preInstall
     install -Dm755 em100 $out/bin/em100
+    install -Dm755 makedpfw $out/bin/makedpfw
     install -Dm644 60-dediprog-em100pro.rules $out/lib/udev/rules.d/dediprog_em100.rules
     runHook postInstall
   '';
