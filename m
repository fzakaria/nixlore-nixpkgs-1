From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: fix some builds
Date: Thu, 10 Apr 2025 00:40:42 +0000
Message-ID: <397451.rc2036327189@nixpkgs.nixlore.dev>
In-Reply-To: <397451.rc2036066488@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev> <397451.rc2036066488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451#discussion_r2036327189
X-GitHub-Login: alexfmpe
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

> Okay, here my short guide to jailbreaking. Our goal has to be that jailbreaks are temporary and can easily be cleaned up. So some or all of the following things are desirable:
> 
> * Adding a date to the comment so that we can later quickly see how bitrotten it is.
> * Adding a link to an upstream issue. In theory jailbreak is a last ressort, we should really nudge upstream to get there shit together.
> * Adding an assert on the current version of the package with the comment, that the jailbreak can probably be dropped on the next release.
> 
> I know this increases friction but in the long term it increases maintainability.

While dates are better than nothing, there's the raised issue of them being a poor man's git blame as the override gets edited over time. On the other hand they survive unrelated formatting passes.
Personally I don't think they're worth the noise for the things which we can automatically detect, a-la https://github.com/NixOS/nixpkgs/pull/384591 but might be useful for more specific situations.
Even the assert I would only add if there was already an upstream PR open/merged that would remove the need for the override.
I do agree with the upstream issue point, and [`haskellPackages.krank`](https://github.com/guibou/krank) can probably increase the payoff with some massaging. Running it on configuration-common.nix directly quickly starts hitting rate limits
