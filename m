From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-way: pull source from github to be able to run unit tests
Date: Mon, 12 May 2025 07:28:46 +0000
Message-ID: <405637.rc2084008118@nixpkgs.nixlore.dev>
In-Reply-To: <405637.patch.3a055bba6991@nixpkgs.nixlore.dev>
References: <405637@nixpkgs.nixlore.dev> <405637.patch.3a055bba6991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405637#discussion_r2084008118
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-way/package.nix b/pkgs/by-name/th/the-way/package.nix
> @@ -1,25 +1,28 @@
> [...]
>    cargoHash = "sha256-GBr0z2iJuk86xkgZd2sAz+ISTRfESDt99g6ssxXhzhI=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  useNextest = true;
> +  useNextest = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
>    postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
