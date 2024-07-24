From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Wed, 24 Jul 2024 18:13:32 +0000
Message-ID: <315411.rc1690238091@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1690161175@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1690161175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1690238091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,29 @@ rec {
> [...]
> +
> +    Type: trim :: string -> string
> +
> +    Example:
> +      trim "   hello, world!   "
> +      => "hello, world!"
> +  */
> +  trim = s:

Nice idea!

This "general function plus typical usage" approach is typical around Nixpkgs. We have `getExe'` plus `getExe`, after all.

Putting `begin` and `end` as false by default is most natural, since they will be overridden anyway: if I want to trim the beginning but not the ending, it would be not so ergonomical to set both explicitly.
