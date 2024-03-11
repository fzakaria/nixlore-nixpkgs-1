From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Mon, 11 Mar 2024 17:04:49 +0000
Message-ID: <286184.rc1520095544@nixpkgs.nixlore.dev>
In-Reply-To: <286184.patch.18703407f206@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.patch.18703407f206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1520095544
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

```suggestion
    in   if match ''[[:space:]]*<.*|.*[[:space:]].*|'' string != null
```
Actually, this regexp is invalid, I didn't check that before. Is this maybe what it should be?
