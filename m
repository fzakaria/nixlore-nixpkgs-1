From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Sat, 15 Feb 2025 23:01:41 +0000
Message-ID: <381123.rc1957205830@nixpkgs.nixlore.dev>
In-Reply-To: <381123.rc1957146243@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.rc1957146243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1957205830
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -44,6 +45,47 @@ buildGoModule rec {
> [...]
> +      --print=false \
> +      --global \
> +      --libpath "$out"/lib
> +    # Set $PATH for the wrapper script manually. gopass-jsonapi's own `$PATH`
> +    # is already provided by `wrapProgram` above.
> +    sed -e '/^export PATH=/d' -i "$out"/lib/gopass_wrapper.sh
> +    wrapProgram "$out"/lib/gopass_wrapper.sh \
> +      --prefix PATH : ${lib.makeBinPath [ "\"$out\"" gnupg ]}

Why should we create an extra package. Is there any other use for `gopass-jsonapi` without a native messaging manifest?

Sidenote: [programs.firefox.nativeMessagingHosts.<name>](https://github.com/NixOS/nixpkgs/commit/60421a1622ac05433afcf0179ff46f937e10096c) is deprecated and [passff-host](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pa/passff-host/package.nix) packages its manifest.
