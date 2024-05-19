From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:25:09 +0000
Message-ID: <312887.rc1606080705@nixpkgs.nixlore.dev>
In-Reply-To: <312887.rc1606061460@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev> <312887.rc1606061460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#discussion_r1606080705
X-GitHub-Login: rhendric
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

`lib` canonically doesn't have to consist of *only* binaries. `pkgconfig` files go in there, for example. The rule of thumb is architecture-dependent or not, and I think all the things I recognize in that system-path.nix excerpt are architecture-independent. A JVM isn't.
