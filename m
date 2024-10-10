From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 15:22:40 +0000
Message-ID: <345554.rc1795669064@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795187584@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795187584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795669064
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +  passthru = {
> +    tests.pytest = callPackage ./tests.nix { };
> +    updateScript = gitUpdater { };
> +    # helpful to easily add these to a nix-shell environment
> +    inherit runtimeDeps;

We need this for tests as well. Ideally it'd be the best to patch these paths in Unblob. This wrapping is one reason I didn't put this derivation in `pythonPackages`, as wrapping would be ineffective when used as a library.
