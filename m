From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 14:36:59 +0000
Message-ID: <265959.rc1477074983@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477063756@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477063756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477074983
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    REFINE_WEBAPP='$out/lib/webapp'
> +    REFINE_LIB_DIR='$out/lib/server/target/lib'
> +
> +    JAVA_HOME='${jdk.home}'
> +
> +    # non-headless mode tries to launch a browser, causing a
> +    # number of purity problems
> +    JAVA_OPTIONS='-Drefine.headless=true'

> These aren't environment variables being set here, they're the contents of `$out/etc/refine.ini` being assembled.

Yeah, I'm aware of that.

> Here I'm just trying to make it behave by default in a more well-behaved & unsurprising manner.

Understood. But does that relate to purity (which in the nix ecosystem is AFAIK usually taken to apply to _build process_ purity)?

And is not launching a browser really less surprising, when the upstream software _does_ launch one by default? (Though, the PGAdmin4 packaged in NixPkgs also doesn't launch one, not even in [its `*-desktopmode` variant](https://search.nixos.org/packages?channel=unstable&show=pgadmin4-desktopmode).)
