From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] malt: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:29 +0000
Message-ID: <271568.patch.863a59b79ef2@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/863a59b79ef2b8a4e3c8448962c8aa77d8d5872c
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/tools/profiling/malt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/profiling/malt/default.nix b/pkgs/development/tools/profiling/malt/default.nix
index 96becd49d5e5..2ba346f6f49a 100644
--- a/pkgs/development/tools/profiling/malt/default.nix
+++ b/pkgs/development/tools/profiling/malt/default.nix
@@ -2,9 +2,9 @@
 , lib
 , fetchFromGitHub
 , cmake
-, nodejs
-, libelf
+, elfutils
 , libunwind
+, nodejs
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ libelf libunwind ];
+  buildInputs = [ elfutils libunwind ];
 
   meta = with lib; {
     description = "Memory tool to find where you allocate your memory";
