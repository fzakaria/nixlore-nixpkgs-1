From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sat, 31 May 2025 16:10:23 +0000
Message-ID: <412589.rc2118017861@nixpkgs.nixlore.dev>
In-Reply-To: <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev> <412589.patch.0e0ac8143c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#discussion_r2118017861
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -174,6 +174,7 @@ mapAliases {
>    inherit (pkgs) pm2; # added 2024-01-22
>    inherit (pkgs) pnpm; # added 2024-06-26
>    postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
> +  inherit (pkgs) prettier; # added 2025-05-31

Since this is now packaged separately, I think it'd be better to be more explicit about the change:

```nix
prettier = lib.warnOnInstantiate "nodePackages.prettier has been replaced by prettier" pkgs.prettier; # added 2025-05-31
```

This is mainly just a nit though, it looks like no other replaced package does this right now.

It might actually be better to just merge this as is, and then add a warning to all moved packages in a seperate PR, but I'll leave that up to you.
