From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Wed, 05 Feb 2025 14:38:35 +0000
Message-ID: <373107.rc1943063253@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1942927463@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1942927463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1943063253
X-GitHub-Login: corngood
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

I'm not against having `autoPatchcilRuntimeId`, and having it take precedence, but if we make it default to `dotnetRuntimeIds` after that (in the hook instead of nix), then we can avoid the rebuild.

It also avoids `buildDotnetModule` having to know about the hook directly.

In the future, hopefully we can come up with a way for the hook to find a default RID even without `buildDotnetModule`.
