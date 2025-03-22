From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: init at 1.14.2
Date: Sat, 22 Mar 2025 13:12:09 +0000
Message-ID: <391924.rc2008769941@nixpkgs.nixlore.dev>
In-Reply-To: <391924.rc2008768620@nixpkgs.nixlore.dev>
References: <391924@nixpkgs.nixlore.dev> <391924.rc2008768620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391924#discussion_r2008769941
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ldflags =
> +    [
> +      "-s"
> +      "-w"
> +      "-X=github.com/TecharoHQ/anubis.Version=v${finalAttrs.version}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "-extldflags=-static"

I'm not sure. Since CGO is enabled by default, I think it is unnecessary, but the upstream builds with it https://github.com/TecharoHQ/anubis/blob/main/.ko.yaml#L12
