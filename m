From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Wed, 01 Oct 2025 07:55:28 +0000
Message-ID: <367491.rc2393754263@nixpkgs.nixlore.dev>
In-Reply-To: <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev> <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#discussion_r2393754263
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chime/default.nix b/pkgs/development/python-modules/chime/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "chime";
> +    rev = "083654b8886463acaff64f72224081a10260373b";
> +    hash = "sha256-t+ri/1JuczUFP7txRU8+5MaETMcsjLnuXbacJMzGf98=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-utils ];

Instead of propagating alsa-utils we should hardcode the path in https://github.com/MaxHalford/chime/blob/main/chime.py#L127 using `substituteInPlace`
