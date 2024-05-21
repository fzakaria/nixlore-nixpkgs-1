From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: fix darwin build and make cross-compilation work
Date: Tue, 21 May 2024 15:18:39 +0000
Message-ID: <310386.rc1608516830@nixpkgs.nixlore.dev>
In-Reply-To: <310386.rc1598080658@nixpkgs.nixlore.dev>
References: <310386@nixpkgs.nixlore.dev> <310386.rc1598080658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310386#discussion_r1608516830
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -41,13 +39,14 @@ let
> [...]
> +      # (can't just patchShebangs or substituteInPlace since makefile unpacks it)
> +      ./curl-impersonate-0.6.1-fix-command-paths.patch
>  
>        # SOCKS5 heap buffer overflow - https://curl.se/docs/CVE-2023-38545.html
>        (fetchpatch {
> -        url = "https://github.com/lwthiker/curl-impersonate/commit/e7b90a0d9c61b6954aca27d346750240e8b6644e.patch";
> +        name = "curl-impersonate-patch-cve-2023-38545.patch";
> +        url = "https://github.com/lwthiker/curl-impersonate/commit/e7b90a0d9c61b6954aca27d346750240e8b6644e.diff";

Nah this is fine, I was just curious.  Thanks for the explanation!
