From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 15:45:04 +0000
Message-ID: <376129.rc1938521084@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938521084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # The pypi archive does not supply any requirements
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'install_requires=read_requirements("requirements.txt"),' "" \
> +      --replace-fail 'extras_require={"dev": read_requirements("dev-requirements.txt")},' ""
> +  '';
> +
> +  # requirements.txt

I don't think we need that comment. Maybe they move to pyproject in the future and then we would need to update this
