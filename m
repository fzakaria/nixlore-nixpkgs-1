From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php{81,82,83,84}Extensions.snmp: remove Darwin conditional
Date: Sun, 03 Nov 2024 19:47:58 +0000
Message-ID: <353479.patch.733c8cddba27@nixpkgs.nixlore.dev>
In-Reply-To: <353479@nixpkgs.nixlore.dev>
References: <353479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353479/commits/733c8cddba2788bb6a2de9fd897bd66f9bae454d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was accidentally inverted, but also it builds fine on Darwin now.
---
 pkgs/top-level/php-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0307e5185a1d..6f4a454b8d14 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -650,8 +650,6 @@ in {
           name = "snmp";
           buildInputs = [ net-snmp openssl ];
           configureFlags = [ "--with-snmp" ];
-          # net-snmp doesn't build on darwin.
-          meta.broken = (!stdenv.hostPlatform.isDarwin);
           doCheck = false;
         }
         {
