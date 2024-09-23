From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: xen: wrap the XSA descriptions inside <details>
Date: Mon, 23 Sep 2024 00:48:55 +0000
Message-ID: <343834.rc1770695711@nixpkgs.nixlore.dev>
In-Reply-To: <343834.rc1770680727@nixpkgs.nixlore.dev>
References: <343834@nixpkgs.nixlore.dev> <343834.rc1770680727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343834#discussion_r1770695711
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -691,10 +691,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -          );
> +          + lib.strings.optionalString (writeAdvisoryDescription != [ ]) ''
> +
> +
> +
> +              This Xen (${version}) has been patched against the following known security vulnerabilities:
> +
> +            ${builtins.concatStringsSep "\n" writeAdvisoryDescription}

  *Doesn’t using an HTML tag like this suppress Markdown syntax inside it? Are you sure this would result in paragraph breaks, etc.?*
I'm reasonably confident that it won't, as `nixos-search` seems to go line-by-line when replacing markdown for HTML. As long as we keep the newlines there, it shouldn't mistake it for more HTML.

  *Perhaps even a definition list with the advisory number and description.*
Now *that* is just a marvelous idea. `<dt>` the current list topic and `<dl>` the `patch.meta.longDescription`. Should actually be reasonably easy to implement with the current functions.
