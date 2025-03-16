From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/bind: support geoip databases
Date: Sun, 16 Mar 2025 23:54:00 +0000
Message-ID: <390533.patch.e6631edc41af@nixpkgs.nixlore.dev>
In-Reply-To: <390533@nixpkgs.nixlore.dev>
References: <390533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390533/commits/e6631edc41af699f605be98893de50a6576e221f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bind/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index 23426039e3c4..78f5af87d02d 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -18,6 +18,8 @@
   enablePython ? false,
   python3,
   enableGSSAPI ? true,
+  enableGeoIPDB ? true,
+  libmaxminddb,
   libkrb5,
   buildPackages,
   nixosTests,
@@ -66,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional stdenv.hostPlatform.isLinux libcap
     ++ lib.optional enableGSSAPI libkrb5
+    ++ lib.optional enableGeoIPDB libmaxminddb
     ++ lib.optional enablePython (python3.withPackages (ps: with ps; [ ply ]))
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
 
