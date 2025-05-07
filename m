From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lon 0.3.0 -> 0.4.0
Date: Wed, 07 May 2025 12:08:40 +0000
Message-ID: <404623.rc2077481101@nixpkgs.nixlore.dev>
In-Reply-To: <404623.patch.9001bb8d1bd1@nixpkgs.nixlore.dev>
References: <404623@nixpkgs.nixlore.dev> <404623.patch.9001bb8d1bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404623#discussion_r2077481101
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
> @@ -2,23 +2,42 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/lon --prefix PATH : ${
> +      lib.makeBinPath [
> +        nix-prefetch-git
> +        gitMinimal
> +      ]
> +    }

Ouch, sorry for missing those on the initial packaging :/
