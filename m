From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-epp-go
Date: Mon, 16 Oct 2023 09:06:59 +0000
Message-ID: <261156.rc1360355802@nixpkgs.nixlore.dev>
In-Reply-To: <261156.rc1360305708@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev> <261156.rc1360305708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156#discussion_r1360355802
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp-go/default.nix b/pkgs/tools/system/auto-epp-go/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

builds for me using 

```
git diff
diff --git a/pkgs/tools/system/auto-epp-go/default.nix b/pkgs/tools/system/auto-epp-go/default.nix
index a5f031e292a9..99dfd5f783a0 100644
--- a/pkgs/tools/system/auto-epp-go/default.nix
+++ b/pkgs/tools/system/auto-epp-go/default.nix
@@ -1,10 +1,10 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGo121Module, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGo121Module rec {
   pname = "auto-epp-go";
   version = "0.1.1-1";
 
-  goPackagePath = "github.com/tfkhdyt/auto-epp-go";
+  vendorHash = null;
 
   ldflags = [ "-s" "-w" ];

```
