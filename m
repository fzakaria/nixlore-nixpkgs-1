From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] allegro5: split outputs -> out, dev
Date: Mon, 14 Apr 2025 19:35:56 +0000
Message-ID: <398651.patch.d9f938cc6dbd@nixpkgs.nixlore.dev>
In-Reply-To: <398651@nixpkgs.nixlore.dev>
References: <398651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398651/commits/d9f938cc6dbd5c1b7123af33d3bfb7e1acef5174
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids referencing apple-sdk in the main output on macOS/Darwin,
which saves over a gigabyte of closure size on programs built with
Allegro 5.

Resolves #397472.
---
 pkgs/development/libraries/allegro/5.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index b8c0b72062ac..77930cf53163 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -100,6 +100,11 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DCMAKE_SKIP_RPATH=ON" ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = with lib; {
     description = "Game programming library";
     homepage = "https://liballeg.org/";
