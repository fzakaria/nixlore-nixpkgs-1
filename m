From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Sun, 09 Feb 2025 14:42:34 +0000
Message-ID: <380446.rc1948123063@nixpkgs.nixlore.dev>
In-Reply-To: <380446.rc1948119752@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev> <380446.rc1948119752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#discussion_r1948123063
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -45,6 +43,7 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    meta = {
> +    changelog = "https://github.com/kha-white/mokuro/releases/tag/${src.tag}";

Which override interface? `.override`, `.overrideAttrs` or `.overridePythonAttrs`?

Also, this is just `rec`-based so this should not be an issue.

Even if we used `finalAttrs.src.tag` and overrode `src` with a value that didn't have the `.tag` value, it would still be mostly fine:
`meta` doesn't need to be able to eval to build the derivation.
