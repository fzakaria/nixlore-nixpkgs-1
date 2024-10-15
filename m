From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 15 Oct 2024 00:17:49 +0000
Message-ID: <348390.rc1800259802@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798653232@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798653232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1800259802
X-GitHub-Login: corngood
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

> That feels incorrect though, unless deps.nix had a way to make some dependencies only downloaded on specific rids.

That's the way it works for all packages right now.  The deps.nix always contains the dependencies for all supported platforms.  You're right that it would be better to track where packages are actually used, and that's something I'd like us to do eventually (similar to how `targetPackages` was recently added to the sdks). 

> So we should pick one and remove the other?

I'm not sure there's a better option than what's in this PR.  I'm playing around with rearranging this so that is cross compiles `unwrapped` instead of just using the cross sdk, but I think it's going to require more build-support fixes.
