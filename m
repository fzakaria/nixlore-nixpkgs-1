From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: init
Date: Tue, 04 Mar 2025 14:16:13 +0000
Message-ID: <384857.rc1979553258@nixpkgs.nixlore.dev>
In-Reply-To: <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
References: <384857@nixpkgs.nixlore.dev> <384857.patch.82ab779a5413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384857#discussion_r1979553258
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  nixfmt-rfc-style,
> +  nixfmt-tree,
> +
> +  settings ? {
> +    # The default is warn, which would be too annoying for people who just care about Nix
> +    on-unmatched = "info";
> +    # Assumes the user is using Git, fails if it's not
> +    tree-root-file = ".git/index";

Sadly this also assumes a non-bare git repo and not using multiple/separate worktrees.

I suspect it will be common for users to only want to modify `tree-root-file`. [Modular settings](https://github.com/NixOS/nixpkgs/pull/384857/files#r1977959034) would make that easier, but for now they'd need to do:

```nix
nixfmt-tree.override (old: {
  settings = old.settings // {
    tree-root-file = "some-other-file";
  };
})
```

Luckily it isn't a nested setting, so they won't need `lib.recursiveUpdate`.

---

I don't have a better default to suggest for now, I think this is more a fundamental issue with the way treefmt searches for the root of the tree.

Maybe down the line, treefmt would allow us to configure a more dynamic method of determining the root, such as defining a script that can be run to test a directory, instead of a plain filename that is tested for existence.

---

I'm not asking for changes: just raising the issue for the record.
