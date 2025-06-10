From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Tue, 10 Jun 2025 18:17:29 +0000
Message-ID: <376541.rc2138521138@nixpkgs.nixlore.dev>
In-Reply-To: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2138521138
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  cmakeBuildType = "Release";
> +
> +  strictDeps = true;
> +
> +  preBuild = ''
> +    # build takes 10 years without this set
> +    HOME=(mktemp -d)

Try to use `writableTmpDirAsHomeHook` instead.
