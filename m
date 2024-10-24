From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 03:06:17 +0000
Message-ID: <350736.rc1814174213@nixpkgs.nixlore.dev>
In-Reply-To: <350736.patch.49606d943aa6@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.patch.49606d943aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814174213
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/combinators.nix b/pkgs/common-updater/combinators.nix
> @@ -120,21 +120,28 @@ rec {
> [...]
> +        else if hasSilentSupport then
> +          ({ supportedFeatures, ... }: supportedFeatures == [ "silent" ])
>          else
>            ({ supportedFeatures, ... }: supportedFeatures == [ ]);
>      in
>  
> -    assert lib.assertMsg (lib.all validateFeatures scripts) "Combining update scripts with features enabled (other than a single script with “commit” and all other with “silent”) is currently unsupported.";
> +    assert lib.assertMsg (lib.all validateFeatures scripts) "Combining update scripts with features enabled (other than “silent” scripts and an optional single script with “commit”) is currently unsupported.";

Is there a reason why this (and the original source) uses fancy quotes instead of normal double quotes?
