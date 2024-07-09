From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 14:06:29 +0000
Message-ID: <325791.rc1670595883@nixpkgs.nixlore.dev>
In-Reply-To: <325791.r2166421254@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.r2166421254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670595883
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

Maybe we could move https://github.com/NixOS/nixpkgs/blob/0101bf7350903d84558b8059d37c2c1a60482ceb/pkgs/top-level/release-cuda.nix#L16-L28 out into a file to make it more reusable and reduce the need for the blanket-allow
