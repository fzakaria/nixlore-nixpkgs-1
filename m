From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 01:09:19 +0000
Message-ID: <348390.rc1798653232@nixpkgs.nixlore.dev>
In-Reply-To: <348390@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1798653232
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

@corngood What would be the best way to use windows target packages here (#343837)? Can't it be simply picked up from the `runtimeId` attribute? Or am I supposed to use nixpkgs cross compiling machinery here?
