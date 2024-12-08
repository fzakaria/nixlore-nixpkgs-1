From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sun, 08 Dec 2024 09:28:04 +0000
Message-ID: <287593.rc1874718734@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1874718734
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  ldflags = [
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

This doesn't seem to update any of the 3 hashes, only the version. Maybe try writing a custom update script, or split the pnpm and go derivations into separate files.
