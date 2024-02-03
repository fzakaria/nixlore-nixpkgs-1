From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:15:03 +0000
Message-ID: <265959.rc1477063756@nixpkgs.nixlore.dev>
In-Reply-To: <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477063756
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

That'd be at runtime, not build time, would it? Are we now also trying to achieve purity at runtime? Or is OpenRefine being run during the builds of any other software?

(Or does non-headless mode try to modify stuff that should at runtime be immutable?)
