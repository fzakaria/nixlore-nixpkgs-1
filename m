From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 09 Dec 2024 18:11:50 +0000
Message-ID: <345554.rc1876462410@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795206218@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795206218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1876462410
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/tests.nix b/pkgs/by-name/un/unblob/tests.nix
> @@ -0,0 +1,28 @@
> [...]
> +    ]
> +    ++ unblob.runtimeDeps;
> +
> +  pytestFlagsArray = [
> +    "--no-cov"
> +    # `disabledTests` swallows the parameters between square brackets
> +    # https://github.com/tytso/e2fsprogs/issues/152
> +    "-k 'not test_all_handlers[filesystem.extfs]'"

I don't want to do this here, because these are the most important regression tests.
