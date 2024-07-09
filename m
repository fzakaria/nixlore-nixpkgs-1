From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 15:50:34 +0000
Message-ID: <325791.rc1670772051@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670595883@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670595883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670772051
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

This line might actually be a bad idea altogether according to [this comment](https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1670596585).
