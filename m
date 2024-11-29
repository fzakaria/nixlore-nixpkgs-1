From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Fri, 29 Nov 2024 13:52:28 +0000
Message-ID: <355762.rc1863557212@nixpkgs.nixlore.dev>
In-Reply-To: <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1863557212
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
> @@ -0,0 +1,49 @@
> [...]
> +    node-pre-gyp
> +  ];
> +
> +  npmBuildScript = "install";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    node-pre-gyp install --build-from-source

Upstream relies on `node-gyp-build` which in turn relies on/supports `prebuildify`. Using that would allow us to use `BCRYPT_PREBUILD` for the consuming package to define the path to our own builds. We could even use a setup hook for that.
