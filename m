From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 06:01:46 +0000
Message-ID: <308152.rc1585923113@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585868115@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585868115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585923113
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gema";
> +  version = "2.0";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/gema/code.git";

The libxz attack changed how the tarballs were built. Distros that pulled from the git repo rather than the tarball were immune.

From [https://www.akamai.com/blog/security-research/critical-linux-backdoor-xz-utils-discovered-what-to-know](https://www.akamai.com/blog/security-research/critical-linux-backdoor-xz-utils-discovered-what-to-know):
> The backdoor is quite complex. For starters, you won’t find it in the xz GitHub repository (which is currently disabled, but that’s besides the point). In what seems like an attempt to avoid detection, instead of pushing parts of the backdoor to the public git repository, the malicious maintainer only included it in source code tarball releases.

While adding gema I thought of libxz and automatically used the git repo in preference to the uploaded tarballs. You rightly point out that there is a performance cost to using git over the tarball.
