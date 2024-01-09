From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Tue, 09 Jan 2024 00:24:38 +0000
Message-ID: <278171.rc1445505618@nixpkgs.nixlore.dev>
In-Reply-To: <278171.patch.c1afdf8afcb2@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev> <278171.patch.c1afdf8afcb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#discussion_r1445505618
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  passthru.updateScript = (lib.getExe (writeShellApplication {
> +    name = "shader-shark-update-script";
> +    runtimeInputs = [ curl common-updater-scripts ];
> +    text = ''
> +      repo_url=${finalAttrs.src.url}
> +    '' + (builtins.readFile ./update.sh);
> +  }));

Not sure if I like this approach, seems unnecessarily complex.

My suggestion is to instead:
- Use `passthru.updateScript = [ ./update.sh finalAttrs.src.url ]`, since the list is passed to the script as parameters: https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript
- In the `update.sh` script, set `repo_url=$1`
- Also make the `update.sh` script self contained (e.g.: use `nix-shell` as shebang)

This will make it easier to maintain in the future.
