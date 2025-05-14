From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Wed, 14 May 2025 18:35:15 +0000
Message-ID: <402167.c2881172932@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2881172932
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only mention I see of mold is in the :linker REPL command

It seems that mold is the [default linker](https://github.com/evcxr/evcxr/blob/b1e3f75e18dd1dd4d4f3b51b97d1014b41997a12/evcxr/src/eval_context.rs#L109-L111):

>   default the linker to mold, then lld, first checking if either are installed
>   neither linkers support macos, so fallback to system (aka default)

> Just wanted to drop here that this now requires mold which isn't supported on darwin. I had evcxr in my nix manifest and was getting errors that I couldn't rebuild due to mold.

I'm slightly confused on how [Ofborg succeeded on darwin](https://github.com/NixOS/nixpkgs/pull/402167/checks?check_run_id=41860995810), but thanks for reporting this!
