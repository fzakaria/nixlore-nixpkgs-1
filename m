From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Mon, 15 Sep 2025 04:39:59 +0000
Message-ID: <410629.rc2347860542@nixpkgs.nixlore.dev>
In-Reply-To: <410629.rc2116473027@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.rc2116473027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2347860542
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,66 @@
> [...]
> +    "--disable-threads"
> +    "--without-x"
> +    "--with-gnu-ld=yes"
> +    # "ac_cv_path_vi_cv_path_sendmail=sendmail"
> +    "vi_cv_path_preserve=/tmp"
> +    "vi_cv_path_shell=/bin/sh"
> +    "vi_cv_revoke=no"
> +  ];

I have commented out the options you point out. I have not run the resulting vi binary for any considerable period of time at this point, but I guess if the binary does not change, then there should be no issue.

As I explain in the comment that is there now, I'm leaving in comments to ease tracking the Debian rules file.
