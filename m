From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sun, 27 Apr 2025 03:39:23 +0000
Message-ID: <397316.rc2061989215@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2061269753@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2061269753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061989215
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,27 @@
> [...]
> +  # TODO: follow RFC 42, but we need a libconfuse format first:
> +  #       https://github.com/NixOS/nixpkgs/issues/401565
> +  # Arrays in `libconfuse` look like this: {"Life", "Universe", "Everything"}
> +  # See https://www.nongnu.org/confuse/tutorial-html/ar01s03.html.
> +  #
> +  # Note: We're using `builtins.toJSON` to escape strings, but JSON strings
> +  # don't have exactly the same semantics as libconfuse strings. For example,
> +  # "${F}" gets treated as an env var reference, see above issue for details.

Thanks for taking a detailed look at this!

For the record, libconfuse *does* allow referencing env vars in quoted strings, i.e., `"this is your home: ${HOME}"` will have `${HOME}` replaced with the contents of the `$HOME` env var.

I'm a little ambivalent on this, but my current leaning is that the "promise" of the nixos module system is that string options make it to the underlying program "unmodified". That is, if a user of some nixos module wants to pass the 4 character string `"${F}"` to a program, they should be able to do that without any knowledge of the fact that the program actually interprets this as a libconfuse string under the hood.

The `mkStrConcat` stuff you're talking about sounds potentially like the right way to handle this: treat strings as meaningless literal values, escaped as necessary, and provide users with richer mechanisms for taking advantage of libconfuse's support for env vars substitution.
