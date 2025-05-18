From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaneuraou: init at 8.60
Date: Sun, 18 May 2025 05:17:58 +0000
Message-ID: <406363.rc2094367269@nixpkgs.nixlore.dev>
In-Reply-To: <406363.rc2092526960@nixpkgs.nixlore.dev>
References: <406363@nixpkgs.nixlore.dev> <406363.rc2092526960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406363#discussion_r2094367269
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaneuraou/package.nix b/pkgs/by-name/ya/yaneuraou/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  meta = {
> +    description = "USI compliant shogi engine";
> +    homepage = "https://github.com/yaneurao/YaneuraOu";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      kachick
> +    ];
> +    mainProgram = "YaneuraOu";

Upstream supports Windows, but I don’t know how to declare a Windows build in nixpkgs, and personally I don’t need it.
In this situation, should I set `platforms = lib.platforms.unix ++ lib.platforms.windows` and also mark the package as `broken = stdenv.hostPlatform.isWindows;`?
