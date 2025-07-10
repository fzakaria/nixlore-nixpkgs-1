From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.19 -> 0.15.2
Date: Thu, 10 Jul 2025 22:45:50 +0000
Message-ID: <424156.rc2198922756@nixpkgs.nixlore.dev>
In-Reply-To: <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev> <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156#discussion_r2198922756
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -35,15 +35,23 @@ in
> [...]
>    };
>  
> +  patches = [
> +    # TODO: remove after https://github.com/gitbutlerapp/gitbutler/issues/9144 got resolved
> +    ./vendor-gix-testtools-from-github.patch
> +
> +    # Frontend doesn't build if dependencies like svelte-comment-injector haven't been built yet
> +    ./build-dependencies-before-frontend.patch

Could/should this patch get upstreamed? If so, we could do `fetchpatch2`.
