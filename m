From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "mailmanPackages: pin to django_3"
Date: Mon, 30 Oct 2023 09:46:44 +0000
Message-ID: <264324.patch.ec1256810803@nixpkgs.nixlore.dev>
In-Reply-To: <264324@nixpkgs.nixlore.dev>
References: <264324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264324/commits/ec12568108032a2734b0d221b261174dc04dd67b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 84f6a6755a0832ca0e9b22c158a13869f3805132.

Mailman now supports Django 4.x.

Link: https://github.com/NixOS/nixpkgs/issues/262907
---
 pkgs/servers/mail/mailman/python.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index e4f96db0224d..e5eb2251b5e1 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -18,8 +18,6 @@ python3.override {
         [1] 72a14ea563a3f5bf85db659349a533fe75a8b0ce
         [2] f931bc81d63f5cfda55ac73d754c87b3fd63b291
       */
-      django = super.django_3;
-
       elasticsearch = super.elasticsearch.overridePythonAttrs ({ pname, ... }: rec {
         version = "7.17.9";
         src = fetchPypi {
