From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vban: init at unstable-2024-02-04
Date: Sun, 27 Apr 2025 14:54:02 +0000
Message-ID: <402026.rc2062649228@nixpkgs.nixlore.dev>
In-Reply-To: <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
References: <402026@nixpkgs.nixlore.dev> <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402026#discussion_r2062649228
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vban/package.nix b/pkgs/by-name/vb/vban/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DCMAKE_C_STANDARD=99"
> +    "-DCMAKE_C_FLAGS=-Wall -Wextra -Wsign-compare -Wshadow -Wno-multichar"
> +    "-DWITH_ALSA=${if alsaSupport then "ON" else "OFF"}"
> +    "-DWITH_PULSEAUDIO=${if pulseSupport then "ON" else "OFF"}"
> +    "-DWITH_JACK=${if jackSupport then "ON" else "OFF"}"
> +  ];
> +
> +  meta = with lib; {

`with lib;` before meta is considered to be anti-pattern. Please inline its usage.
