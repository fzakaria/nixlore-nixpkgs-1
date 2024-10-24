From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:11:35 +0000
Message-ID: <350736.rc1814397320@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814174213@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814174213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814397320
X-GitHub-Login: emilazy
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

As you said, it was already like this in the original code, which was not written by me. These are standard, typographically‐correct quotation marks, in normal use for hundreds of years, far longer than the straight quotes we had to use on computers for a couple decades because of memory limitations.
