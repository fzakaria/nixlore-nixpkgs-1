From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 18:41:21 +0000
Message-ID: <348390.rc1799943897@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798653232@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798653232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1799943897
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/deps.nix b/pkgs/by-name/dn/dnspy/deps.nix
> @@ -0,0 +1,85 @@
> [...]
> +  (fetchNuGet { pname = "Microsoft.Diagnostics.DbgShim.win-arm"; version = "8.0.510501"; hash = "sha256-d1sTw6L4rrOW0WulyoEKAkH+bLj6wqd1vsHivVdlbO0="; })
> +  (fetchNuGet { pname = "Microsoft.Diagnostics.DbgShim.win-arm64"; version = "8.0.510501"; hash = "sha256-jyhrx+x1jKUgNq0zgyte0f8gExiwjgqduj1fLppbaK4="; })
> +  (fetchNuGet { pname = "Microsoft.Diagnostics.DbgShim.win-x64"; version = "8.0.510501"; hash = "sha256-2G/AFIR5/P5NFGzYyC4eQNl+9FZnrbxGjVf0VkQn4FU="; })
> +  (fetchNuGet { pname = "Microsoft.Diagnostics.DbgShim.win-x86"; version = "8.0.510501"; hash = "sha256-t+L9LbwakGnx625hVKunpiyX+jV1abcemP5vHiHGRO4="; })
> +  (fetchNuGet { pname = "Microsoft.Diagnostics.Runtime"; version = "1.1.142101"; hash = "sha256-6diZT/XBSfF2lpZrmcxvqEm8jRb5uAomoXTFiuZiJc8="; })
> +  (fetchNuGet { pname = "Microsoft.DiaSymReader"; version = "2.0.0"; hash = "sha256-8hotZmh8Rb6Q6oD9Meb74SvAdbDo39Y/1m8h43HHjjw="; })
> +  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.win-x64"; version = "8.0.8"; hash = "sha256-pkfKvNeb779TUp9jp19peJjCXK3NGpexaFjWwc3dSBo="; })
> +  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.win-x64"; version = "8.0.8"; hash = "sha256-C0zUiMMAQ9nd1n7PDVoBhCShHzdGI67YFySTpeFH8uE="; })

> None of that is well tested though, so I wouldn't be surprised if you had trouble.

I had to make 5a01bbdbfedb27ee0f99932222bb4446c06b5236 but other than that, it seems to work.

> In theory building the unwrapped dotnet module cross compiled to windows would be the way to do it.

In 6f51f2d8efcf005da61d8cbeedd86353ec10448c I just used a cross dotnet sdk instead making the whole unwrapped module cross compile, is that fine?

> An alternative to actually cross-targeting the whole derivation would be to use `[ "win-x86" "win-x64" ]` there, to match the explicit `runtimeId`.

For this package specifically it would actually be either `[ "win-x64" ]`  or  `[ "win-x86"]`, not both. So I think it would work fine if the code you mentioned just added `dotnet-sdk.targetPackages.${args'.runtimeId}` to `buildInputs`, no?
Generally why is `runtimeId` even a thing? Isn't it redundant when the concept of `targetPlatform` exists in nixpkgs? One advantage that I think it has is that unlike gcc, dotnet-sdk can have multiple target platforms installed at a time, so a single `buildDotnetModule` could in theory output binaries for different platforms (say a C# IDE that compiles remote debugger agents for a lot of different platforms as part of its build process). But `dotnetRuntimeIds` isn't even exposed and `runtimeId` is not a list.
