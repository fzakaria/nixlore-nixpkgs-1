From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vban: init at unstable-2024-02-04
Date: Sun, 27 Apr 2025 14:53:17 +0000
Message-ID: <402026.rc2062649021@nixpkgs.nixlore.dev>
In-Reply-To: <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
References: <402026@nixpkgs.nixlore.dev> <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402026#discussion_r2062649021
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vban/package.nix b/pkgs/by-name/vb/vban/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DCMAKE_VERBOSE_MAKEFILE=OFF"
> +    "-DCMAKE_C_STANDARD=99"
> +    "-DCMAKE_C_FLAGS=-Wall -Wextra -Wsign-compare -Wshadow -Wno-multichar"
> +    "-DWITH_ALSA=${if alsaSupport then "ON" else "OFF"}"
> +    "-DWITH_PULSEAUDIO=${if pulseSupport then "ON" else "OFF"}"
> +    "-DWITH_JACK=${if jackSupport then "ON" else "OFF"}"

Use `lib.cmakeBool`
```suggestion
    (lib.cmakeBool "WITH_ALSA" alsaSupport)
    (lib.cmakeBool "WITH_PULSEAUDIO" pulseSupport)
    (lib.cmakeBool "WITH_JACK" jackSupport)
```
