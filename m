From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] suricata: link nixosTests.suricata to passthru.tests
Date: Sun, 24 Nov 2024 08:32:11 +0000
Message-ID: <358644.patch.99718c938f94@nixpkgs.nixlore.dev>
In-Reply-To: <358644@nixpkgs.nixlore.dev>
References: <358644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358644/commits/99718c938f9435b08ce4f63a764140e9c63d9cc6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2cbf5b1c4b125451c63baa13638ce7515daa4ce3)
---
 pkgs/by-name/su/suricata/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index f06ab310d04f..e8a97c494a9e 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -27,6 +27,7 @@
 , zlib
 , redisSupport ? true, redis, hiredis
 , rustSupport ? true, rustc, cargo
+, nixosTests
 }: let
   libmagic = file;
   hyperscanSupport = stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";
@@ -153,6 +154,8 @@ stdenv.mkDerivation rec {
       --replace "/etc/suricata" "$out/etc/suricata"
   '';
 
+  passthru.tests = { inherit (nixosTests) suricata; };
+
   meta = with lib; {
     description = "Free and open source, mature, fast and robust network threat detection engine";
     homepage = "https://suricata.io";
