From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: remove unused dependencies
Date: Tue, 15 Apr 2025 12:28:53 +0000
Message-ID: <397276.rc2044413621@nixpkgs.nixlore.dev>
In-Reply-To: <397276.patch.71a572c937b0@nixpkgs.nixlore.dev>
References: <397276@nixpkgs.nixlore.dev> <397276.patch.71a572c937b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397276#discussion_r2044413621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -26,6 +26,33 @@ buildNpmPackage rec {
> [...]
> +    #
> +    # This does not affect the behavior. On npm `re2` does not ship
> +    # the build directory and downloads a prebuilt version of the
> +    # `re2.node` binary. This method produces the same result.
> +    cp $NODE_MODULES/re2/build/Release/re2.node re2.node
> +    strip -x re2.node
> +    rm -rf $NODE_MODULES/re2/build
> +    install -Dt $NODE_MODULES/re2/build/Release re2.node

Can we use rm with shopt to exlcude all files except re2.node?
