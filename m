From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 15:11:51 +0000
Message-ID: <325791.rc1670705142@nixpkgs.nixlore.dev>
In-Reply-To: <325791.rc1670595883@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.rc1670595883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670705142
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

Actually, since this is a pr for ollama targeting stable nixpkgs, it might be better to create a new pr allowing cuda's license and backport it, and then ollama's test can be updated once that's done. But I don't care that much either way, whichever you prefer.
