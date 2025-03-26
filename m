From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 26 Mar 2025 16:18:53 +0000
Message-ID: <369283.rc2014542897@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2014542897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
> @@ -0,0 +1,40 @@
> [...]
> +  let
> +    preparedTypstDeps = f typstPkgs;
> +    expandTypstDeps =
> +      ps:
> +      if ps == [ ] then
> +        ps
> +      else
> +        lib.foldl' (acc: p: acc ++ lib.singleton p ++ expandTypstDeps p.typstDeps) [ ] ps;

Is this a similar thing as propagatedBuildInputs, where each dependency's dependencies are added to the buildInputs of the consuming derivations?
