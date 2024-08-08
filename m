From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mongodb-7_0: temporarily switch the license to test builds on CI
Date: Thu, 08 Aug 2024 16:24:30 +0000
Message-ID: <333258.patch.571a84a4ebbe@nixpkgs.nixlore.dev>
In-Reply-To: <333258@nixpkgs.nixlore.dev>
References: <333258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333258/commits/571a84a4ebbe95a8662eac9f93011452bceb929c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/7.0.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index c06fe9b2ff50..b10921a4351c 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   callPackage,
   sasl,
@@ -26,4 +27,5 @@ buildMongoDB {
   version = "7.0.12";
   sha256 = "sha256-kB1Q0dcxB7G/usGs44GTST4766Mb3cCsZRG9Dd+RfRk=";
   patches = [ ./SConstruct-disable-mongo-tooling-metrics.patch ];
+  license = lib.licenses.asl20; # Temporarily switch the license to build on Github
 }
