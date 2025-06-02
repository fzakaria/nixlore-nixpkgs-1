From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.craft-application: 4.10.0 -> 5.3.0
Date: Mon, 02 Jun 2025 20:04:36 +0000
Message-ID: <403264.rc2122049757@nixpkgs.nixlore.dev>
In-Reply-To: <403264.patch.8a5386533f1b@nixpkgs.nixlore.dev>
References: <403264@nixpkgs.nixlore.dev> <403264.patch.8a5386533f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403264#discussion_r2122049757
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charmcraft/package.nix b/pkgs/by-name/ch/charmcraft/package.nix
> @@ -1,12 +1,54 @@
> [...]
> +            --replace-fail "setuptools==75.8.0" "setuptools"
> +
> +          substituteInPlace craft_application/git/_git_repo.py \
> +            --replace-fail "/snap/core22/current/etc/ssl/certs" "${cacert}/etc/ssl/certs"
> +        '';
> +
> +        preCheck = ''
> +          export HOME=$(mktemp -d)

There's a hook for that now, `writableTmpDirAsHomeHook`
