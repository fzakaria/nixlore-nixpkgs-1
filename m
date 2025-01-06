From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chatterino2: generalize expression; chatterino7: init at 7.5.2; chatterino2: 2.5.1 -> 2.5.2
Date: Mon, 06 Jan 2025 03:03:55 +0000
Message-ID: <371181.rc1903604429@nixpkgs.nixlore.dev>
In-Reply-To: <371181.patch.0c2c428391eb@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev> <371181.patch.0c2c428391eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181#discussion_r1903604429
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
> @@ -1,49 +1,44 @@
> [...]
> +      owner = "Chatterino";
> +      repo = "chatterino2";
> +      tag = "v${package.version}";
> +      hash = "sha256-nrw4dQ7QjPPMbZXMC+p3VgUQKwc1ih6qS13D9+9oNuw=";
> +      fetchSubmodules = true;
> +    };
> +
> +    passthru.updateScript = nix-update-script { };

this case seems trivial enough for `gitUpdater { rev-prefix = "v"; }` to solve it

but in this case, if it ain't broke don't fix it
