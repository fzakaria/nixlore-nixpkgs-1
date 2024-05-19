From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:30:27 +0000
Message-ID: <312887.rc1606081472@nixpkgs.nixlore.dev>
In-Reply-To: <312887.rc1606061460@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.rc1606061460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1606081472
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

Hmm, the biggest reason for me to avoid `/lib` was the corresponding comment suggesting that it could be removed:

https://github.com/NixOS/nixpkgs/blob/e7cc61784ddf51c81487637b3031a6dd2d6673a2/nixos/modules/config/system-path.nix#L152

However this FIXME has been sitting there for about ~10 years, see https://github.com/NixOS/nixpkgs/commit/e636e0a5329f546ebcc603d56bb99a0d016370f8#diff-5c7b357730b03feb709650ecc8c17df225af3b31ad01b5142de81b33c4f72639R106

So maybe `$out/lib` would also be okay. If this somehow blocks merging, I'm happy to go for `$out/lib`. But I'd be very curious to understand why `/lib` should be removed.
