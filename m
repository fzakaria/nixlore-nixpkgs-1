From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Tue, 12 Mar 2024 21:40:41 +0000
Message-ID: <286184.rc1522149804@nixpkgs.nixlore.dev>
In-Reply-To: <286184.rc1520095544@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev> <286184.rc1520095544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#discussion_r1522149804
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

Great, looks like that works! The test cases give the same output here.

I thought maybe you could get the same behavior by overriding nix to use clangStdenv but apparently not. Well, doesn't matter now anyway.
