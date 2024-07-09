From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Tue, 09 Jul 2024 16:05:31 +0000
Message-ID: <324659.rc1670799555@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1670596585@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1670596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1670799555
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
> @@ -32,6 +32,7 @@ in
>      };
>  
>      cuda = { ... }: {
> +      nixpkgs.config.allowUnfree = true;

> This will break setups that pass pkgs to lib.nixosSystem.

This is a nixos test, not nixos module, so it itself is responsible for calling nixosSystem?

> This line was added to allow ofborg to directly run ollama's nixos test

I'm not sure whether we want _the_ ofborg to test unfree things. I think so far it hasn't (except by accident). That said, we always wanted _an_ ofborg to do that
