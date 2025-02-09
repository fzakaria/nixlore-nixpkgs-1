From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Sun, 09 Feb 2025 11:23:02 +0000
Message-ID: <378332.rc1948067492@nixpkgs.nixlore.dev>
In-Reply-To: <378332.patch.b960901c9a1b@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev> <378332.patch.b960901c9a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#discussion_r1948067492
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -26,20 +27,8 @@ buildDotnetModule rec {
> [...]
> -          sdk_8_0
> -          sdk_6_0-bin
> -        ])
> -        packages
> -        targetPackages
> -        ;
> -    };
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;

It could be safer to specify the dotnet version to avoid breakages when the next version comes out and will be the default:
```nix
  dotnet-sdk = dotnetCorePackages.sdk_8_0;
  dotnet-runtime = dotnetCorePackages.runtime_8_0;
```
