From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:36:51 +0000
Message-ID: <265959.rc1477066303@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477063756@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477063756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477066303
X-GitHub-Login: risicle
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

These aren't environment variables being set here, they're the contents of `$out/etc/refine.ini` being assembled.

Here I'm just trying to make it behave by default in a more well-behaved & unsurprising manner.
