From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-fancy: unstable-2018-11-25 -> unstable-2023-04-28
Date: Sun, 24 Mar 2024 17:47:10 +0000
Message-ID: <297859.rc1536870423@nixpkgs.nixlore.dev>
In-Reply-To: <297859.patch.5e9ce01f9b58@nixpkgs.nixlore.dev>
References: <297859@nixpkgs.nixlore.dev> <297859.patch.5e9ce01f9b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297859#discussion_r1536870423
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -43,12 +37,16 @@ stdenv.mkDerivation rec {
>      cp i3lock-fancy $out/bin/i3lock-fancy
>      ln -s $out/bin/i3lock-fancy $out/bin/i3lock
>      cp icons/lock*.png $out/share/i3lock-fancy/icons
> +
> +    wrapProgram $out/bin/i3lock-fancy \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils fontconfig gawk getopt i3lock-color imagemagick scrot ]}

Add `runHook {pre,post}Install`, and `installManPage doc/i3lock-fancy.1` from installShellFiles.
