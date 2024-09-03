From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Tue, 03 Sep 2024 17:53:53 +0000
Message-ID: <339303.rc1742456992@nixpkgs.nixlore.dev>
In-Reply-To: <339303.patch.dc17aed4595c@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.patch.dc17aed4595c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1742456992
X-GitHub-Login: emilazy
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

I don’t understand how this works. `(x: x) // { }` is an error. Is this some `__functor` magic? I think I would prefer something like `replaceVarsWith { doCheck = false; } ./file { … }`, where `replaceVars = replaceVarsWith { }`.
