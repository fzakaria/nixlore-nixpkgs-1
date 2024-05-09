From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Thu, 09 May 2024 16:01:20 +0000
Message-ID: <301730.rc1595656052@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1593718582@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1593718582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1595656052
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "stoplightio";
> +      repo = "vscode-spectral";
> +      rev = "v${version}";
> +      hash = "sha256-TWy+bC6qhTKDY874ORTBbvCIH8ycpmBiU8GLYxBIiAs=";
> +    };
> +

FYI: https://github.com/NixOS/nixpkgs/issues/296856
It explained why `packageJSON` would cause an IFD.
And it seems that we should not have used mkYarnPackage in the first place. 🫠
