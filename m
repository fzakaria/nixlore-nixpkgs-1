From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Sun, 08 Dec 2024 03:08:55 +0000
Message-ID: <362101.rc1874602715@nixpkgs.nixlore.dev>
In-Reply-To: <362101.rc1874580844@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev> <362101.rc1874580844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#discussion_r1874602715
X-GitHub-Login: codgician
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

In the latest iteration I added `meta.platforms = lib.platforms.linux;` to make this package Linux-only, as the project does not support Darwin officially.
