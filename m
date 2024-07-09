From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 13:14:03 +0000
Message-ID: <325791.rc1670511846@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670489638@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670489638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670511846
X-GitHub-Login: abysssol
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

> spent 20' now thinking about scopes and reading `customisation.nix`

So did you not realize that `prev ? linuxPackages` was referring to the previous package arguments? If so, it seems the solution is to change the name to make it more obvious.

> I also struggle to argue whether this is an implementation detail or a part of the public interface

I'm not sure I understand what you mean. Are you asking if passing a function to `override` is intended behavior or an implementation detail? I found it documented [here](https://ryantm.github.io/nixpkgs/using/overrides/), which seems to imply that it's intended to be used as such.
