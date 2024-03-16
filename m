From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: init at 1.2.1
Date: Sat, 16 Mar 2024 16:58:08 +0000
Message-ID: <290455.rc1527201085@nixpkgs.nixlore.dev>
In-Reply-To: <290455.rc1527125417@nixpkgs.nixlore.dev>
References: <290455@nixpkgs.nixlore.dev> <290455.rc1527125417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290455#discussion_r1527201085
X-GitHub-Login: drupol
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

Hey,

This is not mostly not opinionated.

1. There's multiple initiative going on to remove `with lib;`, see it by yourself: https://github.com/NixOS/nixpkgs/pull/293767
2. That might be the most opinionated comment indeed, it's usually better to keep attributes alphabetically in `meta` to ease finding them. For the top attributes, keeping them by appearance is recommended.
