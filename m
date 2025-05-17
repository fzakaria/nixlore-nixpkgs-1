From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 13:48:44 +0000
Message-ID: <407904.rc2094127356@nixpkgs.nixlore.dev>
In-Reply-To: <407904.rc2094113594@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.rc2094113594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094127356
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/mk-stub.nix b/pkgs/os-specific/darwin/apple-sdk/mk-stub.nix
> @@ -1,14 +1,26 @@
> [...]
> +in
> +msg: version: pname:
> +lib.warnOnInstantiate
> +  (
> +    if builtins.isString msg then
> +      "${msg}.${pname}: ${common}"
> +    else
> +      "${msg.prefix}.${pname}: ${common} ${msg.suffix}"

Awesome, removing the `prefix`/`suffix` shenanigans makes a lot of the messiness go away, yeah.
