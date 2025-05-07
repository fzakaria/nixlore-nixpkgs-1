From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 07 May 2025 05:50:37 +0000
Message-ID: <384691.rc2076836528@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc2072504107@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc2072504107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2076836528
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -112,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        "-D bundled-gsl=OFF"

I cannot reproduce my thinking from back then. I have checked the source and it is definitely also used in the murmur server. So GSL is definitely needed for the server. I'm adding it there too. I was not able to prove that this is also used for the overlay, as I couldn't identify its source code yet. Will investigate further there.
