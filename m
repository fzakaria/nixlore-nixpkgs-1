From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:10:24 +0000
Message-ID: <344344.rc1779902238@nixpkgs.nixlore.dev>
In-Reply-To: <344344.rc1779902055@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev> <344344.rc1779902055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#discussion_r1779902238
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -33,7 +34,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    (python3.pkgs.textual.overrideAttrs (oldAttrs: rec {
> +      version = "0.47.0";
> +      src = fetchPypi {
> +        pname = "textual";
> +        version = "0.47.0";
> +        sha256 = "sha256-YTkSBBqoc55O9yi7KYttAPK/4/5SisZLwMzAb0/2VuA=";
> +      };
> +    }))

This at least gets it building. But, the contents of the tests failing seemed like it would indicate another issue going on. Try this and see if it fixes the issue you were seeing.
