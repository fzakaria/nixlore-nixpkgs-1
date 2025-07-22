From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: improvements to derivation (no rebuild)
Date: Tue, 22 Jul 2025 23:43:16 +0000
Message-ID: <417564.rc2224021923@nixpkgs.nixlore.dev>
In-Reply-To: <417564.rc2187409298@nixpkgs.nixlore.dev>
References: <417564@nixpkgs.nixlore.dev> <417564.rc2187409298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417564#discussion_r2224021923
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -74,6 +74,8 @@ lib.warnIf (withDocs != null)
>      patchFlags = [ "-p0" ];
>  
>      patches = upstreamPatches ++ [
> +      # enable PGRP_PIPE when building on recent kernels as well
> +      # https://github.com/NixOS/nixpkgs/pull/77196

Having refreshed my memory, the way I understand the issue is:

* The intended logic was: `PGRP_PIPE` should be enabled on kernel versions from 2.4 onwards
* The original actual (wrong) logic was: enable `PGRP_PIPE` on kernels with versions `2.[456789]*|[34]*`. This incorrectly caused `PGRP_PIPE` to get disabled on 5.x kernels.
* The upstream fix was to change the logic to the more correct: enable `PGRP_PIPE` _unless_ the kernel version is `1.*|2.[[0123]]*`
* The fix in #77196 was to change the logic to: always enable `PGRP_PIPE`, regardless of the kernel version seen during the build.

I still prefer the solution from #77196, as in the case that we're building this derivation on an ancient kernel, we still want the result to be reproducible (and thus target *running* on more recent kernels, even when *building* on an ancient one). I'm not sure if it's even possible to run this build on such old kernels in practice, though.

So the choice is between "an unlikely non-reproducibility" on one side and "having to maintain this patch" on the other side. I don't have a particularly strong preference.
