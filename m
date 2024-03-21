From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 08:03:47 +0000
Message-ID: <288072.rc1533393786@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533393786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -67,6 +80,7 @@ stdenv.mkDerivation rec {
>    in
>    ''
>      wrapProgram $out/bin/86Box \
> +      --unset QT_PLUGIN_PATH \
>        "''${qtWrapperArgs[@]}" \
>        --prefix ${libPathVar} : "${libPath}"
>    '';

I also think it doesn't make sense this `--unset`. Also, although it's not code you wrote, I must say I would have implemented this additional `--prefix` path completely different - I'd use `makeWrapperArgs+=(...)` in a `preFixup`, and I wouldn't use `dontWrapQtApps`.
