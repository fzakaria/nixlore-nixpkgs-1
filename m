From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sat, 29 Mar 2025 09:21:04 +0000
Message-ID: <384691.rc2019759908@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990290127@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990290127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2019759908
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -114,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet

He means they switched back to upstream rnnoise in mumble master which is in nixpkgs. See https://github.com/mumble-voip/mumble/pull/6607
This also means renamenoise will probably never get packaged as the only user of  (as far as I know) no longer depends on it.
