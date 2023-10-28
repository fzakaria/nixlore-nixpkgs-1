From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireproxy: use buildGo120Module
Date: Sat, 28 Oct 2023 00:17:03 +0000
Message-ID: <263724.rc1375130151@nixpkgs.nixlore.dev>
In-Reply-To: <263724.patch.58262c13489c@nixpkgs.nixlore.dev>
References: <263724@nixpkgs.nixlore.dev> <263724.patch.58262c13489c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263724#discussion_r1375130151
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireproxy/default.nix b/pkgs/tools/networking/wireproxy/default.nix
> @@ -22,6 +22,9 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-LBLEb2oVi5ILNtoOtmJZ7NC7hMvLZcexYAxwmb4iUBo=";
>  
> +  doInstallCheck = true;
> +  installCheckPhase = "$out/bin/wireproxy --version";

Why not `passthru.tests.version = testers.testVersion { ... };` instead?
