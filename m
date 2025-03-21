From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Fri, 21 Mar 2025 01:24:05 +0000
Message-ID: <391402.rc2006699396@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2006665411@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2006665411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2006699396
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -3,58 +3,81 @@
> [...]
> +  makeLixScope =
> +    {
> +      lix,
> +      nix-eval-jobs,
> +    }:
> +    lib.makeScope newScope (
> +      self:
> +      lib.recurseIntoAttrs {

hm. i am not sure. probably yes and probably yes.

you can test it with `nix-eval-jobs --expr 'with import ./. {}; { inherit lixPackages; }'` or something like that and confirm it has all the expected attributes; it obeys recurseForDerivations.

```
dev/nixpkgs » nix-eval-jobs --expr 'with import ./. {}; { inherit lixPackages_stable; }' | jq -rs '.[] | .attr'
lixPackages_stable.Security
lixPackages_stable.aws-sdk-cpp
lixPackages_stable.boehmgc
lixPackages_stable.lix
lixPackages_stable.nix-eval-jobs
```
