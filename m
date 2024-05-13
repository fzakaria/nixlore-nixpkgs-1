From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: fix darwin build and make cross-compilation work
Date: Mon, 13 May 2024 14:39:48 +0000
Message-ID: <310386.rc1598596744@nixpkgs.nixlore.dev>
In-Reply-To: <310386.rc1598080658@nixpkgs.nixlore.dev>
References: <310386@nixpkgs.nixlore.dev> <310386.rc1598080658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310386#discussion_r1598596744
X-GitHub-Login: lilyinstarlight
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

Ah I guess when I added the patch name (which I usually add descriptive names to them so it's not just a commit hash), I must have changed it to `.diff` and not thought much about it. GitHub's `.patch` endpoints and `.diff` endpoints give slightly different formats and `.diff` is the one that is a single patch file (`.patch` gives a git commit patchset that cannot necessarily be applied with `patch` tool)

For a single commit it does not matter, but especially when multiple commits are involved, you must use the `.diff` endpoint with our tooling

If it's blocking merge, I can get on my laptop later and push a change reverting it

Thank you!
