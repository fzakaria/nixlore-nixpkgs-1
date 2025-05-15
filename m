From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/rl-2505: wrangle in nixpkgs and nixos split
Date: Thu, 15 May 2025 23:28:16 +0000
Message-ID: <407453.rc2092097234@nixpkgs.nixlore.dev>
In-Reply-To: <407453.rc2092086920@nixpkgs.nixlore.dev>
References: <407453@nixpkgs.nixlore.dev> <407453.rc2092086920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407453#discussion_r2092097234
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -386,14 +450,70 @@
> [...]
>  - `gerbera` now has wavpack support.
>  
> +- `buildGoModule` now supports a self-referencing `finalAttrs:` parameter
> +  containing the final arguments including overrides.
> +  This allows packaging configuration to be overridden in a consistent manner by
> +  providing an alternative to `rec {}` syntax.
> +
> +- Caddy can now be built with plugins by using `caddy.withPlugins`, a `passthru` function that accepts an attribute set as a parameter. The `plugins` argument represents a list of Caddy plugins, with each Caddy plugin being a versioned module. The `hash` argument represents the `vendorHash` of the resulting Caddy source code with the plugins added.

`caddy.withPlugins` is a Nixpkgs interface. I think the module excerpt here is just a way to illustrate it rather than say it's only for NixOS
