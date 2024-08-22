From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 13:12:45 +0000
Message-ID: <330684.rc1727034354@nixpkgs.nixlore.dev>
In-Reply-To: <330684.rc1726858831@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.rc1726858831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1727034354
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Wayland autoclicker";
> +    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
> +    homepage = "https://github.com/phonetic112/wl-clicker";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.Flameopathic ];
> +    mainProgram = "wl-clicker";
> +    platforms = platforms.all;

If the package is supposed to work on said platforms, but is broken, we should use `broken = ...;`. If it is not supposed to work at all, then set it in platforms.

If it doesn't build on darwin (I haven't checked) and aarch64-linux, you can use `broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;`
