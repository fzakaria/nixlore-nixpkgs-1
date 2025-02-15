From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Sat, 15 Feb 2025 17:14:09 +0000
Message-ID: <381123.rc1957159535@nixpkgs.nixlore.dev>
In-Reply-To: <381123.rc1957146243@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.rc1957146243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1957159535
X-GitHub-Login: doronbehar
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

> How about we add a custom `gopass_wrapper.sh`

TBH, I think this name is simply not clear enough, and I dislike the imperative design of upstream towards these installations etc. How about the following idea:

Create a `gopass-jsonapi-native-messaging` package that will hold all the native messaging files needed for all the browsers? Including a path to a `gopass-jsonapi` wrapper that will be compatible with all browsers?
