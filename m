From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 13:00:24 +0000
Message-ID: <325791.rc1670489638@nixpkgs.nixlore.dev>
In-Reply-To: <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670489638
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

This is clever. Maybe too clever: I didn't know `.override` can be used with a function, and spent 20' now thinking about scopes and reading `customisation.nix` 🙃. I also struggle to argue whether this is an implementation detail or a part of the public interface
