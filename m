From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: fix build failure with shell completion
Date: Wed, 10 Jul 2024 04:18:29 +0000
Message-ID: <326008.rc1671590242@nixpkgs.nixlore.dev>
In-Reply-To: <326008.patch.a73b7c503dd7@nixpkgs.nixlore.dev>
References: <326008@nixpkgs.nixlore.dev> <326008.patch.a73b7c503dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326008#discussion_r1671590242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doppler/package.nix b/pkgs/by-name/do/doppler/package.nix
> @@ -26,8 +27,9 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''

Thanks for the eval fix. This is more correct:

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
