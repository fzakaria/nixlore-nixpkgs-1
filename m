From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Mon, 21 Apr 2025 13:26:04 +0000
Message-ID: <377720.rc2052383676@nixpkgs.nixlore.dev>
In-Reply-To: <377720.rc2052298825@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev> <377720.rc2052298825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#discussion_r2052383676
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sonarlint-nvim/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "schrieveslaach";
> +    repo = "sonarlint.nvim";
> +    rev = "0b78f1db800f9ba76f81de773ba09ce2222bdcc2";
> +    hash = "sha256-EUwuIFFe4tmw8u6RqEvOLL0Yi8J5cLBQx7ICxnmkT4k=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Is there any reason that I should prefer `unstableGitUpdater` to `nix-update-script`?

By reading the docs https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts I understand that `nix-update-script` is much more powerful and does what I need.

Also I picked this package `pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix` as reference since it's the most similar to what I'm packaging (a pure Lua plugin that's hosted not on GitHub and with no version tags) and I see that it also uses `nix-update-script`
