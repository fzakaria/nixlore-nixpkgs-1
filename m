From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Tue, 12 Mar 2024 19:17:12 +0000
Message-ID: <286184.rc1522001500@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1520095544@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1520095544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1522001500
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -1,19 +1,91 @@
> [...]
> +   *
> +   * Dovecot is sometimes touchy about strings being quoted, so this only
> +   * quotes the string when it is actually needed.
> +   */
> +  escapeDovecotString = string:
> +    let
> +      escapedString = escape ["\\" "\""] string;
> +    in   if match ''[[:space:]]*<.*|.*[[:space:]#"\].*|'' string != null

I checked the linked issue but the mentioned problem does not appear to be present inside a Darling (macOS on Linux emulator) container, so I’m unable to reproduce this macOS-only behaviour locally. The pattern is supposed to say “starts with `<` (ignoring whitespace) OR contains at least one whitespace, `#`, `"` or `\` character OR is empty” in any case.

I’ve updated the regexp to something that should hopefully work on macOS too – if it’s just the empty variant it dislikes. Please also check if the test vector I posted produces the same results: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1520494131 (there actually was a bug that single-lined strings containing only whitespace would also be trimmed).
