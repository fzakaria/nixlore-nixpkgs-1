From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 02 Apr 2025 16:08:13 +0000
Message-ID: <384691.rc2025166946@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2025166946
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -132,7 +132,10 @@ let
>          "-D bundle-qt-translations=OFF"
>          "-D bundled-json=OFF"
>          "-D bundled-gsl=OFF"
> -        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet
> +        # upstream  switched back from renamenoise to rnnoise, which is packaged
> +        # https://github.com/mumble-voip/mumble/pull/6607
> +        # so switch to that as soon as upstream releases
> +        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs

Why? We don't need that documentation. We don't need to reinvent Mumble documentation. That only adds burden to us maintainers. Remove related commits.
