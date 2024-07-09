From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 13:54:26 +0000
Message-ID: <325791.rc1670575774@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670489638@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670489638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670575774
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -3,12 +3,19 @@ let
> [...]
>      };
>    };
> +  unstableOverrides = {
> +    inherit (cfg) acceleration;
> +  };
> +
> +  ollamaPackage = cfg.package.override (prev:
> +    if prev ? linuxPackages then stableOverrides else unstableOverrides);

> So did you not realize that prev ? linuxPackages was referring to the previous package arguments? If so, it seems the solution is to change the name to make it more obvious.

No, in the current version that is quite clear

> I found it documented [here](https://ryantm.github.io/nixpkgs/using/overrides/), which seems to imply that it's intended to be used as such.

👍🏻
