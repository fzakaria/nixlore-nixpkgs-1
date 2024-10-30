From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 20:32:28 +0000
Message-ID: <350177.rc1823353601@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1821794025@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1821794025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1823353601
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    mkdir --parents "$out"
> +    cp --recursive * "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \

Either or could be fine, though I'm more inclined to try using `autoPatchelf` first, since it's designed for that.

My main concern is that having such a long and manual `patchelf` is prone to breakage in future updates, and having a more automated approach would definitely be better.
