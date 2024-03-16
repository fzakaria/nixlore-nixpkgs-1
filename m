From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: init at 1.2.1
Date: Sat, 16 Mar 2024 16:21:49 +0000
Message-ID: <290455.rc1527196467@nixpkgs.nixlore.dev>
In-Reply-To: <290455.rc1527125417@nixpkgs.nixlore.dev>
References: <290455@nixpkgs.nixlore.dev> <290455.rc1527125417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290455#discussion_r1527196467
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    # Install all PPD files with read and write permissions for owner, and read for group and others
> +    for ppd in ./ppds/*.ppd; do
> +      install -Dm644 $ppd $out/share/cups/model/label/$(basename $ppd)
> +    done
> +  '';
> +
> +  meta = with lib; {

This is a very opinionated nit-pick 😅. I've re-ordered the attributes to match their order of appearance in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#chap-meta) in a00854bc080107ed3d042e9991bfc6f1f3097647, and kept using `with lib;` (DRY) like as shown in the manual.
