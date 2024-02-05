From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: init at r3510
Date: Mon, 05 Feb 2024 10:35:53 +0000
Message-ID: <286460.rc1477977880@nixpkgs.nixlore.dev>
In-Reply-To: <286460.patch.2ff03b2eb206@nixpkgs.nixlore.dev>
References: <286460@nixpkgs.nixlore.dev> <286460.patch.2ff03b2eb206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286460#discussion_r1477977880
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    SDL2
> +    libogg
> +    libvorbis
> +    ffmpeg
> +  ] ++ lib.optionals stdenv.isLinux [
> +    openal
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    openalSoft

[q2pro relies on <(Open)AL/atext.h>](https://github.com/skullernet/q2pro/blob/d7e4d98b51a69e4bc0f9394626d7227e59c4c628/src/client/sound/qal.h#L25) which is not present in OpenAL.framework on macOS, therefore opting to use [openal-soft](https://github.com/kcat/openal-soft) instead.
