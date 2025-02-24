From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Mon, 24 Feb 2025 20:47:38 +0000
Message-ID: <384857.rc1968396952@nixpkgs.nixlore.dev>
In-Reply-To: <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1968396952
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    on-unmatched = "info"
> +    # Assumes the user is using Git, fails if it's not
> +    tree-root-file = ".git/index"
> +
> +    [formatter.nixfmt]
> +    command = "nixfmt"
> +    includes = ["*.nix"]
> +    EOF

I feel like it'd be nicer to define this as a package attr - should be more readable and more overridable too.

E.g.
```nix
passthru.settings = {
  # ...
};

settingsFile = writers.writeTOML "treefmt.toml" finalAttrs.passthru.settings;
```

Or maybe `settings` makes more sense as a package argument, rather than a passthru? Or both?
