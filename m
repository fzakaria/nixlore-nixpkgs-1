From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 09:35:38 +0000
Message-ID: <296127.rc1528186341@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1527153706@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1527153706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528186341
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mkdir -p $out
> +    cp -av usr/* $out
> +    rm -rf usr
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    # Add command line args to wrapGApp.

Seems not. I changed the package to be a mix of mine and yours and it is now much simpler and still working.
I tested on plasma6/wayland with both xwayland and native via ozone and it seems to be working fine.
