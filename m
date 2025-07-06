From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:49:23 +0000
Message-ID: <422796.rc2188087847@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188087847
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  pythonImportsCheck = [ "lean_explore" ];
> +
> +  postInstall = ''
> +    # Wrap the leanexplore command to ensure subprocesses have the correct PYTHONPATH
> +    wrapProgram $out/bin/leanexplore \
> +      --set PYTHONPATH "$PYTHONPATH"

@GaetanLepage (the first pythonista i could recall), if you don't mind a ping: is this a good idea?
