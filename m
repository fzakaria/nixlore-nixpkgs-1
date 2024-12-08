From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Sun, 08 Dec 2024 23:27:12 +0000
Message-ID: <362101.rc1875082324@nixpkgs.nixlore.dev>
In-Reply-To: <362101.rc1874580844@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev> <362101.rc1874580844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#discussion_r1875082324
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
> @@ -63,14 +65,24 @@ python.pkgs.buildPythonApplication rec {
>  
>    dontWrapPythonPrograms = false;
>  
> -  meta = {
> +  passthru = {
> +    tests = {

`passthru.tests` are still evaluated on Darwin regardless IIRC
