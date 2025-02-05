From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 05 Feb 2025 14:07:19 +0000
Message-ID: <373107.rc1943008964@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1942927463@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1942927463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1943008964
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -193,6 +192,9 @@ let
>          toString dotnet-runtime.__propagatedSandboxProfile
>        );
>  
> +      # Implicit autoPatchcilHook compatibility
> +      autoPatchcilRuntimeId = args.autoPatchcilRuntimeId or hostRuntimeId;

It is not possible, since the patching is made only for a single RID, and it needs to be the RID that is being built for.
