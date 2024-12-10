From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 04:45:18 +0000
Message-ID: <362772.rc1877298535@nixpkgs.nixlore.dev>
In-Reply-To: <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877298535
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -127,15 +123,17 @@ stdenv.mkDerivation (finalAttrs: {
>        $out/bin/shadps4
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater {
> -    tagFormat = "v.*";
> -    tagPrefix = "v.";
> +  passthru = {
> +    tests.openorbis-example = nixosTests.shadps4;

```suggestion
    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
      inherit (nixosTests) shadps4;
    };
```
This makes sure OfBorg won't evaluate and try to build the test on platforms that don't support it (specifically Mac :p)
