From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Sat, 16 Mar 2024 11:15:35 +0000
Message-ID: <295600.rc1527154989@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1523760472@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1523760472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1527154989
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    description = "Qt-based GUI to use your ProtonMail account with your local e-mail client";
> +    longDescription = ''
> +      An application that runs on your computer in the background and seamlessly encrypts
> +      and decrypts your mail as it enters and leaves your computer.
> +
> +      To work, use secret-service freedesktop.org API (e.g. Gnome keyring) or pass.
> +    '';
> +    mainProgram = "protonmail-bridge";

Thanks for the contribution, looking forward to this - gave it a try myself some time ago but gave up fighting with vcpkg ;)

Do you plan to extend the derivations then to make the gui-derivation reuse the cli-one as base and only extend the needed attributes to have one variant/derivation to build the cli from so if I use the other package I'm sure the cli still works?

or use as withGui attribute like we do https://github.com/NixOS/nixpkgs/blob/00fabffe1cb59794afe6ccdff9b6076f7c98b089/pkgs/by-name/ls/lshw/package.nix#L9 and do two callPackages one with and one without?
