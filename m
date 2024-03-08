From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kminion: init at 2.2.6
Date: Fri, 08 Mar 2024 06:03:42 +0000
Message-ID: <293189.rc1517201968@nixpkgs.nixlore.dev>
In-Reply-To: <293189.rc1516823634@nixpkgs.nixlore.dev>
References: <293189@nixpkgs.nixlore.dev> <293189.rc1516823634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293189#discussion_r1517201968
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-6yfQVoY/bHMA4s0IN5ltnQdHWnE3kIKza36uEcGa11U=";
> +
> +  doCheck = false;
> +
> +  passthru.updateScript = ./update.sh;
> +

I think it only gets automatically updated from repology by default\[1\], and since it would only be on repology from nixpkgs (when this merges)\[2\], I don't think it  would be automatically updated, so I'm pretty sure we should keep this to get updates from github releases (correct me if I'm wrong, I don't have a great understanding of the bot).

\[1\]: https://github.com/NixOS/nixpkgs/blob/f98a3ccfa6faa5da98aa361835f005fc9a148f5d/doc/stdenv/stdenv.chapter.md?plain=1#L513
\[2\]: https://repology.org/projects/?search=kminion
