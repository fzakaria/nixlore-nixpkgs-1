From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: fix some builds
Date: Wed, 09 Apr 2025 20:04:47 +0000
Message-ID: <397451.rc2036066488@nixpkgs.nixlore.dev>
In-Reply-To: <397451.patch.ac8df4d02277@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev> <397451.patch.ac8df4d02277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451#discussion_r2036066488
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2969,6 +2969,9 @@ self: super:
>      }))
>  
>    ];
> +
> +  # jailbreak to allow hedgehog >= 1.5

Okay, here my short guide to jailbreaking. Our goal has to be that jailbreaks are temporary and can easily be cleaned up. So some or all of the following things are desirable:

* Adding a date to the comment so that we can later quickly see how bitrotten it is.
* Adding a link to an upstream issue. In theory jailbreak is a last ressort, we should really nudge upstream to get there shit together.
* Adding an assert on the current version of the package with the comment, that the jailbreak can probably be dropped on the next release.

I know this increases friction but in the long term it increases maintainability.
