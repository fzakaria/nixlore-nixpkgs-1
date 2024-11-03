From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Sun, 03 Nov 2024 19:46:10 +0000
Message-ID: <337490.rc1827053118@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1733266674@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1733266674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1827053118
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.which # removes comp warning
> +  ];
> +
> +  buildInputs = [
> +    pkgs.fzf # enables fuzzy finding

That is not ideal. This will end up in the user's shell configuration. If fzf gets garbage collected / updated, they would need to update their configuration manually.
