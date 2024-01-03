From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoci: Add version literal and shell completions
Date: Wed, 03 Jan 2024 08:11:56 +0000
Message-ID: <263801.rc1440171394@nixpkgs.nixlore.dev>
In-Reply-To: <263801.rc1438951259@nixpkgs.nixlore.dev>
References: <263801@nixpkgs.nixlore.dev> <263801.rc1438951259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263801#discussion_r1440171394
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoci/default.nix b/pkgs/tools/misc/diffoci/default.nix
> @@ -16,12 +19,30 @@ buildGoModule rec {
> [...]
> +    "-X=github.com/reproducible-containers/${pname}/cmd/${pname}/version.Version=v${version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall =
> +    let
> +      diffoci = if stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform then "\"$out\"" else buildPackages.diffoci;

Done.
