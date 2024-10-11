From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weblate: fix version constraints
Date: Fri, 11 Oct 2024 12:50:35 +0000
Message-ID: <347722.rc1796912403@nixpkgs.nixlore.dev>
In-Reply-To: <347722.rc1795967753@nixpkgs.nixlore.dev>
References: <347722@nixpkgs.nixlore.dev> <347722.rc1795967753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347722#discussion_r1796912403
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -44,6 +44,12 @@ python.pkgs.buildPythonApplication rec {
>      hash = "sha256-cIwCNYXbg7l6z9OAkMAGJ783QI/nCOyrhLPURDcDv+Y=";
>    };
>  
> +  # https://github.com/WeblateOrg/weblate/commit/1cf2a423b20fcd2dde18a43277311334e38208e7
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \

Nice, didn't know about this
