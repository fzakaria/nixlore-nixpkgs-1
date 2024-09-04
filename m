From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Wed, 04 Sep 2024 13:10:19 +0000
Message-ID: <339303.rc1743764234@nixpkgs.nixlore.dev>
In-Reply-To: <339303.rc1742456992@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.rc1742456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1743764234
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1329,7 +1329,9 @@ with pkgs;
>  
>    replaceDependency = callPackage ../build-support/replace-dependency.nix { };
>  
> -  replaceVars = callPackage ../build-support/replace-vars { };
> +  replaceVars = callPackage ../build-support/replace-vars { } // {
> +    withoutCheck = callPackage ../build-support/replace-vars { doCheck = false; };
> +  };

I agree with @emilazy that `__functor` should be avoided when possible, it can be very confusing. I like the idea of `replaceVarsWith` more, especially because the same pattern is being used elsewhere too. Check out the [docs for `lib.fileset.gitTracked`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.fileset.gitTracked) as an example how such a pair of functions can be crosslinked together in the docs, but nesting one under the other would also be fine imo.
