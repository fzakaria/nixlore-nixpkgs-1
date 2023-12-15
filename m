From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidcheck: Simplify installation, update, pkg-config
Date: Fri, 15 Dec 2023 16:03:51 +0000
Message-ID: <274297.rc1428148231@nixpkgs.nixlore.dev>
In-Reply-To: <274297.patch.a7447f9e338f@nixpkgs.nixlore.dev>
References: <274297@nixpkgs.nixlore.dev> <274297.patch.a7447f9e338f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274297#discussion_r1428148231
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
> @@ -3,40 +3,48 @@
> [...]
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +  };
>  
>    meta = with lib; {
>      description = "A C++ framework for property based testing inspired by QuickCheck";
>      inherit (src.meta) homepage;

```suggestion
    inherit (finalAttrs.src.meta) homepage;
```
