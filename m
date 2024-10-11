From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.locale: restore locale data
Date: Fri, 11 Oct 2024 20:40:22 +0000
Message-ID: <347817.rc1797405431@nixpkgs.nixlore.dev>
In-Reply-To: <347817.rc1796566800@nixpkgs.nixlore.dev>
References: <347817@nixpkgs.nixlore.dev> <347817.rc1796566800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347817#discussion_r1797405431
X-GitHub-Login: reckenrode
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

It’s not unusual for a package that needs to generate some data to have special handling for cross-compilation (e.g., ICU and ncurses). I can move it to a passthru derivation, so `adv_cmds.locale` works as it did before.
