From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Sun, 02 Mar 2025 20:11:33 +0000
Message-ID: <379703.rc1976706104@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1976706104
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  sourceRoot = "${src.name}/server";
> +  npmDepsHash = "sha256-Qi41qDJ0WR0QWw7guhuz1imT51SqI7mORGjNbmZWnio=";
> +
> +  nativeBuildInputs = [ esbuild ];
> +
> +  # Tries to do funny things (install all packages for the entire repo) if you don't override it. This is just a copy paste
> +  # from the package.json.
> +  buildPhase = ''

Missing `runHook preBuild` and `runHook postBuild`.
