From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Thu, 21 Mar 2024 10:40:04 +0000
Message-ID: <297224.rc1533626729@nixpkgs.nixlore.dev>
In-Reply-To: <297224.rc1533600497@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.rc1533600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1533626729
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -78,53 +76,87 @@ let
> [...]
> +    mv -v repart-output.json ${imageFileBasename}* $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit amendRepartDefinitions;
> +  };

No, it's not set
