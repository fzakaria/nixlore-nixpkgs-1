From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: xen: wrap the XSA descriptions inside <details>
Date: Mon, 23 Sep 2024 00:40:51 +0000
Message-ID: <343834.rc1770680727@nixpkgs.nixlore.dev>
In-Reply-To: <343834.patch.a20a36614245@nixpkgs.nixlore.dev>
References: <343834@nixpkgs.nixlore.dev> <343834.patch.a20a36614245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343834#discussion_r1770680727
X-GitHub-Login: emilazy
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

Doesn’t using an HTML tag like this suppress Markdown syntax inside it? Are you sure this would result in paragraph breaks, etc.?

Probably it should be an actual list if we’re going to get this fancy, anyway. Perhaps even a definition list with the advisory number and description.
