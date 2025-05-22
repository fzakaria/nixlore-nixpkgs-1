From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: reenable OpenGL on darwin
Date: Thu, 22 May 2025 13:30:16 +0000
Message-ID: <409525.rc2102570466@nixpkgs.nixlore.dev>
In-Reply-To: <409525.rc2101461652@nixpkgs.nixlore.dev>
References: <409525@nixpkgs.nixlore.dev> <409525.rc2101461652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409525#discussion_r2102570466
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -39,7 +39,7 @@
>    ibusSupport ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin,
>    jackSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
>    libdecorSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
> -  openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
> +  openglSupport ? !stdenv.hostPlatform.isWindows,

> I think it'd be better to keep the current, slightly safer logic while adding a special case for Darwin

I restored the logic and added a comment why darwin is a special case.

> Also, why `!isWindows`?

`sdl3.meta.platforms` is set to `unix ++ windows` while `libGL` has it set to `unix` so only windows is excluded by the availability check. It would probably work on windows but we would have to remove `libGL` from `buildInputs`.
