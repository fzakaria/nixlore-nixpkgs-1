From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] x2goclient: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:21 +0000
Message-ID: <348577.patch.03fae2ef6911@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/03fae2ef6911194c83509636fdc7f8b7867a7c33
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 pkgs/applications/networking/remote/x2goclient/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/x2goclient/default.nix b/pkgs/applications/networking/remote/x2goclient/default.nix
index 551f8e57f7a0..a9182b739fbf 100644
--- a/pkgs/applications/networking/remote/x2goclient/default.nix
+++ b/pkgs/applications/networking/remote/x2goclient/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , fetchurl
 , cups
 , libssh
@@ -15,7 +16,7 @@
 , pkg-config
 }:
 
-qt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "x2goclient";
   version = "4.1.2.2";
 
