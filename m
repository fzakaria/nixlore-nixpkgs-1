From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Wed, 12 Jun 2024 13:34:48 +0000
Message-ID: <316248.rc1636477762@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1636477762
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    black
> +    youtube-transcript-api
> +    pytube
> +  ];
> +
> +  build-system = with python3.pkgs; [
> +    hatchling
> +    pythonRelaxDepsHook

`pythonRelaxDepsHook` should go to `nativeBuildInputs`.
`build-system` only accepts python packages.
> build-system ? []: Build-time only Python dependencies. Items listed in build-system.requires/setup_requires.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
