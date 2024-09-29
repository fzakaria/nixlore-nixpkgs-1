From: "kraanzu" <kraanzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:42:06 +0000
Message-ID: <344344.rc1779906381@nixpkgs.nixlore.dev>
In-Reply-To: <344344.rc1779902055@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev> <344344.rc1779902055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#discussion_r1779906381
X-GitHub-Login: kraanzu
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

Yes I checked it now. Its failing for some reason, it was working fine a few days ago. idk. Im new to nix myself so maybe I didn't understand something but thank you, I'll test again
