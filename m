From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sun, 17 Dec 2023 15:19:19 +0000
Message-ID: <268299.rc1429188627@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1429172464@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1429172464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1429188627
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D keymapp "$out/bin/${pname}"
> +    install -Dm644 ${./keymapp.png} "$out/share/pixmaps/keymapp.png"

Upstream doesn't provide it (there is no icon in the downloaded `.tar.gz` file). I got it from archlinux package, so we could use that:
https://aur.archlinux.org/cgit/aur.git/plain/keymapp.png?h=zsa-keymapp-bin
If I remember correctly then the Archlinux package maintainer got the image directly from app developers.

Also, I can host the image somewhere if that is preferred.
