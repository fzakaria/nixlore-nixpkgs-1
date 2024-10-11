From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.locale: restore locale data
Date: Fri, 11 Oct 2024 07:50:24 +0000
Message-ID: <347817.rc1796566800@nixpkgs.nixlore.dev>
In-Reply-To: <347817.patch.48ae217cc56c@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev> <347817.patch.48ae217cc56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817#discussion_r1796566800
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -76,25 +112,53 @@ mkAppleDerivation {
> [...]
> +          ''
> +            export PATH=$PWD:$PATH
> +          ''
> +        else
> +          ''
> +            export PATH=$PWD:${lib.getBin buildPackages.darwin.adv_cmds}/bin
> +          ''
> +      )

Actually, why don’t we just split this locale stuff back into its own package? This clearly just wants a `nativeBuildInputs = [ darwin.adv_cmds ];`, we’re having to compose two separate build systems in one derivation, and one of them goes to a different output anyway. I think it would be a lot nicer to just have a separate package for the locale data.
