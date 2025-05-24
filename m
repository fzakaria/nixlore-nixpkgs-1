From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cubeb: add myself to maintainers and make more cusomizable, signal-desktop.ringrtc: use cubeb from nixpkgs
Date: Sat, 24 May 2025 10:05:57 +0000
Message-ID: <408510.rc2105777377@nixpkgs.nixlore.dev>
In-Reply-To: <408510.patch.a87981df9aa3@nixpkgs.nixlore.dev>
References: <408510@nixpkgs.nixlore.dev> <408510.patch.a87981df9aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408510#discussion_r2105777377
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
> @@ -58,12 +62,27 @@ stdenv.mkDerivation {
> [...]
> +    "Name: libcubeb
> +    Description: Cross platform audio library
> +    Version: 0.0.0
> +    Requires.private: libpulse
> +    Libs: -L"$out/lib" -lcubeb
> +    Libs.private: -lstdc++"
> +  '';
> +

I wonder whether it wouldn't be better to just vendor the patch that you submitted upstream, so that the .pc file is correctly generated?
Not blocking for this PR though.
