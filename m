From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Mon, 11 Mar 2024 22:39:17 +0000
Message-ID: <286184.rc1520506647@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1520095544@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1520095544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1520506647
X-GitHub-Login: dblsaiko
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

Oh, I guess this hits https://github.com/NixOS/nix/issues/1537. It fails to evaluate on my Mac.
```
error: invalid regular expression '[[:space:]]*<.*|.*[[:space:]#"\].*|'
```
~~The | needs to be escaped for it to work everywhere:~~
```suggestion
    in   if match ''[[:space:]]*<.*\|.*[[:space:]#"\].*\|'' string != null
```
edit: Oh wait, no, those are alternatives as in `(a|b)`. Didn't know that worked without the parentheses.
