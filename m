From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Sat, 07 Dec 2024 23:40:21 +0000
Message-ID: <362101.rc1874580844@nixpkgs.nixlore.dev>
In-Reply-To: <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev> <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#discussion_r1874580844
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

```suggestion
    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
```
These prevents OfBorg from attempting to evaluate and build this test on non-Linux platforms (where it will never work)
