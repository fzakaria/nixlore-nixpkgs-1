From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:38:13 +0000
Message-ID: <409878.rc3237301965@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.63fd999ec40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237301965
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +    # Use non-versioned uv_build and include all sub-packages
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'uv_build>=0.11.7,<0.12.0' 'uv_build' \
> +      --replace-fail 'module-root = ""' 'module-root = ""
> +      module-name = ["core", "demo", "drive", "e2e", "wopi"]
> +      data = ["data"]
> +      namespace = true'

Multi-line replaces are a bit annoying to understand. Would you mind using a patch instead?
