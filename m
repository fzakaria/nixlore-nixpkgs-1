From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] suricata: link nixosTests.suricata to passthru.tests
Date: Sat, 23 Nov 2024 21:04:27 +0000
Message-ID: <358570.patch.1f15ba4df8a3@nixpkgs.nixlore.dev>
In-Reply-To: <358570@nixpkgs.nixlore.dev>
References: <358570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358570/commits/1f15ba4df8a3b28dcf21a7037f911da7137427a4
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
