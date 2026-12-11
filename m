From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bash-supergenpass, cht-sh, domination, hivelytracker and 6 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:58:20 +0000
Message-ID: <600691.rc4893144680@nixpkgs.nixlore.dev>
In-Reply-To: <600691.rc4889278922@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev> <600691.rc4889278922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691#discussion_r4893144680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrootage/package.nix b/pkgs/by-name/rr/rrootage/package.nix
> @@ -48,8 +48,13 @@ stdenv.mkDerivation {
>      substituteInPlace "src/screen.c" --replace "/usr/share/games/rrootage" "$out/share/games/rrootage"
>      substituteInPlace "src/soundmanager.c" --replace "/usr/share/games/rrootage" "$out/share/games/rrootage"
>      substituteInPlace "src/barragemanager.cc" --replace "/usr/share/games/rrootage" "$out/share/games/rrootage"
> +    substituteInPlace src/makefile.lin \
> +      --replace-fail "sdl-config" "${lib.getExe' (lib.getDev SDL) "sdl-config"}"

It does. Moved SDL to `nativeBuildInputs` and dropped the `substituteInPlace`.
