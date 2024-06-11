From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Tue, 11 Jun 2024 21:02:02 +0000
Message-ID: <318548.rc1635477860@nixpkgs.nixlore.dev>
In-Reply-To: <318548.r2111446530@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.r2111446530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1635477860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tbump/default.nix b/pkgs/development/tools/tbump/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-OF5xDu3wqKb/lZzx6fPP0XyHNhcTL8DsX2Ka8MNVyHA=";
> +  };
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +        --replace 'tomlkit = "^0.11"' 'tomlkit = ">=0.11"'
> +  '';

Use also the `pythonRelaxDepsHook`
