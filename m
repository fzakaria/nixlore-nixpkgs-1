From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: allow overriding which plugins to build
Date: Sat, 14 Jun 2025 16:32:43 +0000
Message-ID: <416553.rc2147020114@nixpkgs.nixlore.dev>
In-Reply-To: <416553.patch.215873371de6@nixpkgs.nixlore.dev>
References: <416553@nixpkgs.nixlore.dev> <416553.patch.215873371de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416553#discussion_r2147020114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
> @@ -49,7 +52,7 @@ stdenv.mkDerivation {
>  
>    env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
>  
> -  postFixup = ''
> +  postFixup = lib.optional (lib.any (x: x == "vitalium") plugins || plugins == [ ]) ''

```suggestion
  postFixup = lib.optionalString (lib.any (x: x == "vitalium") plugins || plugins == [ ]) ''
```
