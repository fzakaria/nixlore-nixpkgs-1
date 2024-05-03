From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 03 May 2024 16:22:55 +0000
Message-ID: <296049.rc1589420900@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1527605261@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1527605261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1589420900
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p ./var/data
> +    mv ./var/cache ./var/cache.sample
> +    mv ./var/log ./var/log.sample
> +    mv ./var/data ./var/data.sample
> +    ln -s /var/lib/kimai/var/cache ./var/cache
> +    ln -s /var/lib/kimai/var/log ./var/log
> +    ln -s /var/lib/kimai/var/data ./var/data
> +    ln -s /var/lib/kimai/var/plugins ./var/plugins

@GGG-KILLER It is not impure due to the creation of symlinks, the targets of the symlinks are not created, those must be created by the user on their system (or the service creates it for them). 

I would like what you mention:

> This make it so that if people want to have 2 or more instances if kimai running on their server, they'll implicitly share the same directory as well.

I am not sure if this is possible though. This particular PHP package insists on managing its cache (runtime) files in its installation directory. 

See for example this issue: https://github.com/kimai/kimai/issues/4589

It appears to be non-configurable right now.

Let me know if you think of a way in which this could be improved, but right now it seems impossible to tell Kimai to NOT use its installation directory for runtime cache. This is why the symlinks are created during installation, so that during runtime it can write outside of the store (where the symlinks point). Without the symlinks, it just fails to work properly because it attempts to write on the nix store, which it cant of course.
