From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] code-cursor: add darwin
Date: Mon, 03 Feb 2025 06:56:37 +0000
Message-ID: <379019.rc1938870572@nixpkgs.nixlore.dev>
In-Reply-To: <379019.patch.531eaa793a92@nixpkgs.nixlore.dev>
References: <379019@nixpkgs.nixlore.dev> <379019.patch.531eaa793a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379019#discussion_r1938870572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -5,93 +5,143 @@
> [...]
> +    inherit version pname;
> +    src = source;
> +  };
>  
> -  appimageInstall = ''
> -    runHook preInstall
> +in
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
For easier overriding.
