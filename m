From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.craft-application: 4.10.0 -> 5.3.0
Date: Tue, 03 Jun 2025 12:25:00 +0000
Message-ID: <403264.rc2123657480@nixpkgs.nixlore.dev>
In-Reply-To: <403264.patch.6b0cc29998b6@nixpkgs.nixlore.dev>
References: <403264@nixpkgs.nixlore.dev> <403264.patch.6b0cc29998b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403264#discussion_r2123657480
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -4,26 +4,29 @@
> [...]
>    pyproject = true;
> +
>    build-system = with python3Packages; [ setuptools-scm ];
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace-fail "setuptools~=80.8.0" "setuptools"
> +  '';
> +

Does using `pythonRelaxDeps` is an option here?
