From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:18:08 +0000
Message-ID: <312887.rc1606079689@nixpkgs.nixlore.dev>
In-Reply-To: <312887.rc1606061460@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.rc1606061460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1606079689
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-jvm/hook.sh b/pkgs/by-name/sh/share-jvm/hook.sh
> @@ -0,0 +1,12 @@
> [...]
> +
> +shareJvm() {
> +    if [ "${dontShareJvm-}" = 1 ]; then return; fi
> +
> +    if [ ! -d "${!outputBin:?}" ]; then return; fi
> +
> +    mkdir -p "${!outputBin:?}/share/jvm"
> +    ln -fs "${!outputBin:?}" "${!outputBin:?}/share/jvm/${name}"

I have skimmed [FHS 2.3](https://refspecs.linuxfoundation.org/FHS_2.3/fhs-2.3.pdf) before choosing `$out/share/jvm`. It reads like from another planet. I think that `/lib` is wrong, `/share` is also wrong, and the FHS won't really help you because it is just not written to spec what we are doing here.

`/share` is (ab)used by many others: https://github.com/NixOS/nixpkgs/blob/e7cc61784ddf51c81487637b3031a6dd2d6673a2/nixos/modules/config/system-path.nix#L154-L165
