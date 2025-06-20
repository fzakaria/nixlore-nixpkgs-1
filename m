From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: move to finalAttrs pattern and enable tests
Date: Fri, 20 Jun 2025 13:34:06 +0000
Message-ID: <418263.rc2159020247@nixpkgs.nixlore.dev>
In-Reply-To: <418263.patch.d1da9cce7caa@nixpkgs.nixlore.dev>
References: <418263@nixpkgs.nixlore.dev> <418263.patch.d1da9cce7caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418263#discussion_r2159020247
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
> @@ -38,11 +70,34 @@ buildGoModule rec {
>      ln -vs $server/bin/spire-server $out/bin/spire-server
>    '';
>  
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

```suggestion
  doInstallCheck = true;
```

`stdenv.buildPlatform.canExecute stdenv.hostPlatform` condition will be applied by stdenv
