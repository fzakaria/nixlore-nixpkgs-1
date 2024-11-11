From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos: add passthru.tests.version and updateScript
Date: Mon, 11 Nov 2024 14:33:22 +0000
Message-ID: <354982.rc1836764887@nixpkgs.nixlore.dev>
In-Reply-To: <354982.patch.8bc113158cd2@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev> <354982.patch.8bc113158cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982#discussion_r1836764887
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
> @@ -17,6 +20,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      inherit version;
> +
> +      package = typos;
> +      command = "typos --version";
> +    };

Unless it was failing without making those changes, that is the default behaviour for the version tester https://github.com/NixOS/nixpkgs/blob/8ebd7303198eb72927b8891bf22c28dbdda8bcd1/doc/build-helpers/testers.chapter.md?plain=1#L177-L179
```suggestion
    tests.version = testers.testVersion { package = typos;  };
```
