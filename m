From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp-cli: 0.0.1748404992-ga3f78f -> 0.0.1748865683-g71e54e
Date: Sun, 01 Jun 2025 20:26:32 +0000
Message-ID: <411982.rc2119564595@nixpkgs.nixlore.dev>
In-Reply-To: <411982.patch.f2f7b44cb20c@nixpkgs.nixlore.dev>
References: <411982@nixpkgs.nixlore.dev> <411982.patch.f2f7b44cb20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411982#discussion_r2119564595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -69,6 +71,10 @@ buildNpmPackage rec {
>    '';
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests.version = testers.testVersion {
> +    package = amp-cli;
> +    command = "HOME=$(mktemp -d) amp --version";
> +  };

`buildNpmPackage` supports `finalAttrs` by now, so it's better, to use `finalAttrs.finalPackage`.

```suggestion
  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "HOME=$(mktemp -d) amp --version";
  };
```

This will then also work when overriding.
