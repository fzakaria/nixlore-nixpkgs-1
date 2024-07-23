From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Tue, 23 Jul 2024 19:35:33 +0000
Message-ID: <324665.rc1688615812@nixpkgs.nixlore.dev>
In-Reply-To: <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev> <324665.patch.ac93a0467d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#discussion_r1688615812
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
> @@ -37,6 +38,11 @@ rustPlatform.buildRustPackage rec {
>  
>    disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
>  
> +  buildInputs = [ pkgs.glibcLocales ];
> +
> +  LANG = "en_US.UTF-8";
> +  LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";

```suggestion
  env.LANG = "en_US.UTF-8";
  env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
```
