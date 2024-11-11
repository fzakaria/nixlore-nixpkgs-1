From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos: add passthru.tests.version and updateScript
Date: Mon, 11 Nov 2024 14:47:45 +0000
Message-ID: <354982.rc1836793938@nixpkgs.nixlore.dev>
In-Reply-To: <354982.rc1836764887@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev> <354982.rc1836764887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982#discussion_r1836793938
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

@kachick sorry for the orginal typo, i updated the comment but you had updated by then. it should be 
```nix
tests.version = testers.testVersion { package = typos; };
```
Which specifies the package. Terribly sorry.
