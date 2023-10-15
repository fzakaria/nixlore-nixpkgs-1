From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ddclient: 3.10.0 -> 3.11.0_1
Date: Sun, 15 Oct 2023 16:01:55 +0000
Message-ID: <261241.patch.e5ffa94c4d3c@nixpkgs.nixlore.dev>
In-Reply-To: <261241@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241/commits/e5ffa94c4d3c57bf02cf6604e7cd0dcfb9c42098
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the changelog[1], ddclient uses curl instead of perl
IO::Socket::IP and IO::Socket::SSL now.

[1] https://github.com/ddclient/ddclient/blob/d4f9816a6ad86b64caf77af3a15770ca1c1619da/ChangeLog.md#2023-10-15-v3110_1
---
 pkgs/tools/networking/ddclient/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index c56629a9b741..25223e9819dd 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -1,8 +1,8 @@
-{ lib, fetchFromGitHub, perlPackages, autoreconfHook, iproute2, perl }:
+{ lib, fetchFromGitHub, perlPackages, autoreconfHook, iproute2, perl, curl }:
 
 perlPackages.buildPerlPackage rec {
   pname = "ddclient";
-  version = "3.10.0";
+  version = "3.11.0_1";
 
   outputs = [ "out" ];
 
@@ -10,7 +10,7 @@ perlPackages.buildPerlPackage rec {
     owner = "ddclient";
     repo = "ddclient";
     rev = "v${version}";
-    sha256 = "sha256-wWUkjXwVNZRJR1rXPn3IkDRi9is9vsRuNC/zq8RpB1E=";
+    sha256 = "sha256-pl1kbzY5nUIvx1QiDdL9TP4vKtQnnv3RWklE4gbxXCw=";
   };
 
   postPatch = ''
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = with perlPackages; [ IOSocketINET6 IOSocketSSL JSONPP ];
+  buildInputs = [ curl ] ++ (with perlPackages; [ JSONPP ]);
 
   installPhase = ''
     runHook preInstall
