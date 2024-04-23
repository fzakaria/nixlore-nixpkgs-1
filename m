From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] dnscrypt-proxy: add testVersion
Date: Tue, 23 Apr 2024 15:12:52 +0000
Message-ID: <306307.patch.f7f5ba0d2ef7@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/f7f5ba0d2ef70bd57dc404ec305d364ece78e4ce
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoModule does not support finalAttrs
---
 pkgs/tools/networking/dnscrypt-proxy/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dnscrypt-proxy/default.nix b/pkgs/tools/networking/dnscrypt-proxy/default.nix
index 319e8d9f822a..946bc4781833 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, testers, dnscrypt-proxy }:
 
 buildGoModule rec {
   pname = "dnscrypt-proxy";
@@ -15,6 +15,10 @@ buildGoModule rec {
     sha256 = "sha256-A9Cu4wcJxrptd9CpgXw4eyMX2nmNAogYBRDeeAjpEZY=";
   };
 
+  passthru.tests.version = testers.testVersion {
+    package = dnscrypt-proxy;
+  };
+
   meta = with lib; {
     description = "A tool that provides secure DNS resolution";
 
