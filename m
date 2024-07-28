From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add support for `pacret` hardening flag on aarch64
Date: Sun, 28 Jul 2024 15:58:57 +0000
Message-ID: <324429.rc1694274458@nixpkgs.nixlore.dev>
In-Reply-To: <324429.patch.745046d26650@nixpkgs.nixlore.dev>
References: <324429@nixpkgs.nixlore.dev> <324429.patch.745046d26650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324429#discussion_r1694274458
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1550,6 +1550,14 @@ sorry, unimplemented: __builtin_clear_padding not supported for variable length
>  
>  This flag adds the `-fstack-clash-protection` compiler option, which causes growth of a program's stack to access each successive page in order. This should force the guard page to be accessed and cause an attempt to "jump over" this guard page to crash.
>  
> +#### `pacret` {#pacret}
> +
> +This flag adds the `-mbranch-protection=pac-ret` compiler option on aarch64 linux targets. This uses ARM v8.3's Pointer Authentication feature to sign function return pointers before adding them to the stack. The pointer's authenticity is then validated before returning to its destination. This dramatically increases the difficulty of ROP exploitation techniques.

Nit: `aarch64-linux` or “AArch64 Linux”.

Looks good other than that. This or https://github.com/NixOS/nixpkgs/pull/326819 will need rebasing after the other lands, right? Do you have a preference for which goes first?
