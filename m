From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Mon, 05 May 2025 14:32:05 +0000
Message-ID: <403725.rc2073571229@nixpkgs.nixlore.dev>
In-Reply-To: <403725.patch.a32bcc1665ad@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev> <403725.patch.a32bcc1665ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#discussion_r2073571229
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
> @@ -18,26 +18,38 @@
> [...]
> +    hash = "sha256-BCLejk0sVym+HRCfnTl5LTOGUMrQdxZbqhrCnIpzsvM=";
>    };
>  
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = stableVersion;
> +
>    postPatch = ''
>      substituteInPlace pyproject.toml  \
>        --replace-fail "--cov-report=" ""  \

~nit: `pytest-cov-stub` would be a bit neater (unless it doesn't work for some reason).~
