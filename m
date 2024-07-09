From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Tue, 09 Jul 2024 15:52:43 +0000
Message-ID: <324659.rc1670774989@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1670596585@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1670596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1670774989
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ollama.nix b/nixos/tests/ollama.nix
> @@ -32,6 +32,7 @@ in
>      };
>  
>      cuda = { ... }: {
> +      nixpkgs.config.allowUnfree = true;

I don't understand why this is a problem. Can you explain in more detail how `lib.nixosSystem` would fail because a test vm enabled `allowUnfree`?

> There is an assert in that module that fails in this case.

What assert in what module?

Also, why pass `pkgs` to `lib.nixosSystem`? I don't see what the purpose of that is, or what that might accomplish.

This line was added to allow ofborg to directly run ollama's nixos test (ie `@ofborg test ollama`) since it previously failed to evaluate it, complaining about the unfree cuda dependencies. Do you know any way to solve this problem without causing errors when passing `pkgs` to `lib.nixosSystem`?
