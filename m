From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 14:17:12 +0000
Message-ID: <376129.rc1938502686@nixpkgs.nixlore.dev>
In-Reply-To: <376129.r2588564536@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.r2588564536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938502686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,58 @@
> [...]
> +  doCheck = false;
> +
> +  # The pypi archive does not supply any requirements
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'install_requires=read_requirements("requirements.txt"),' "" \
> +      --replace-fail 'extras_require={"dev": read_requirements("dev-requirements.txt")},' ""
> +  '';

`postPatch` should go right after `src = `.
