From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 02:52:28 +0000
Message-ID: <296321.rc1527028034@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.b55261221775@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.b55261221775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527028034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,8 +1,33 @@
> [...]
> +let
> +  inherit
> +    (
> +      if stdenvNoCC.isx86_64 then
> +        {
> +          version = "10.12";
> +          stubs = darwin-stubs;
> +        }

can this be defined another way then using the architecture? seems like it will be problematic if we try to get the x64 and aarch64 to be unified.
