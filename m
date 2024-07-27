From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vatprism: init at 0.3.5
Date: Sat, 27 Jul 2024 09:47:53 +0000
Message-ID: <329794.rc1693931113@nixpkgs.nixlore.dev>
In-Reply-To: <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
References: <329794@nixpkgs.nixlore.dev> <329794.patch.532a0e5a1b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329794#discussion_r1693931113
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      desktopName = "VATprism";
> +      exec = "vatprism";
> +      terminal = false;
> +      icon = "vatprism";
> +    })
> +  ];
> +
> +  mvnHash = "sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=";

It fails to build on `aarch64-linux`, looks like the hash changed for aarch64-linux.

[Log from ofborg](https://github.com/NixOS/nixpkgs/pull/329794/checks?check_run_id=27993435718(
```
[INFO] Total time:  34.146 s
[INFO] Finished at: 2024-07-27T07:43:17Z
[INFO] ------------------------------------------------------------------------
buildPhase completed in 36 seconds
Running phase: installPhase
calling 'postInstall' function hook 'copyDesktopItems'
error: hash mismatch in fixed-output derivation '/nix/store/9nq4y95jbqy3ymk8is9g1xwc05vqyy68-vatprism-0.3.5-maven-deps.drv':
         specified: sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=
            got:    sha256-x0nFt2C7dZqMdllI1+Io9SPBY2J/dVgBTVb9T24vFFI=
error: 1 dependencies of derivation '/nix/store/npxc84b6bs4makfijnxxz5sj3v1h9kqy-vatprism-0.3.5.drv' failed to build
```

Maybe something like this should work?
```suggestion
  mvnHash = if (stdenv.isLinux && stdenv.isAarch64)
    then "sha256-x0nFt2C7dZqMdllI1+Io9SPBY2J/dVgBTVb9T24vFFI="
    else "sha256-9uyNCUqnMgpiwm2kz544pWNB/SkRpASm2Dln0e4yZos=";
```
