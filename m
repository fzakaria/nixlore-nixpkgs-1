From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aribb25: remove xcbuild
Date: Mon, 04 Nov 2024 23:21:32 +0000
Message-ID: <353728.patch.2cc02eca4def@nixpkgs.nixlore.dev>
In-Reply-To: <353728@nixpkgs.nixlore.dev>
References: <353728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353728/commits/2cc02eca4defd10db8e770bf9204bc5688c89d27
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included in stdenv now.
---
 pkgs/development/libraries/aribb25/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
index 2c22c586b6fb..e90b99c2831a 100644
--- a/pkgs/development/libraries/aribb25/default.nix
+++ b/pkgs/development/libraries/aribb25/default.nix
@@ -7,7 +7,6 @@
   pkg-config,
   pcsclite,
   PCSC,
-  xcbuild,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +26,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
+  ];
+
   buildInputs = if stdenv.hostPlatform.isDarwin then [ PCSC ] else [ pcsclite ];
 
   patches =
