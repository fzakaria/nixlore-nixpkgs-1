From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2025-06-02
Date: Thu, 26 Jun 2025 11:34:19 +0000
Message-ID: <420108.rc2168853848@nixpkgs.nixlore.dev>
In-Reply-To: <420108.patch.dfdc2ee42f3d@nixpkgs.nixlore.dev>
References: <420108@nixpkgs.nixlore.dev> <420108.patch.dfdc2ee42f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420108#discussion_r2168853848
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jqjq/package.nix b/pkgs/by-name/jq/jqjq/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    jaq
> +    bashNonInteractive
> +  ];
> +
> +  # For some reason it doesn't detect the Makefile

Can you set `checkTarget = test-jqjq`? (potentially with JQ=jaq` exported in the preCheck phase, or through `env.JQ`.
