From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 22:45:54 +0000
Message-ID: <363439.rc1879020163@nixpkgs.nixlore.dev>
In-Reply-To: <363439.patch.e8df65937267@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.patch.e8df65937267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1879020163
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -194,19 +194,27 @@ mkWrapper type (
> [...]
> -          [
> -            ./update.sh
> -            majorVersion
> -          ];
> -      };
> +      // lib.optionalAttrs (type == "sdk") (
> +        let
> +          overridePackage = builtins.seq finalAttrs.finalPackage.drvPath;

The name is confusing because it doesn't override anything AFAICT. It forces eval of the SDK in order to abort early when it's insecure, so how about `forceSDKEval`?

I also think that's not immediately obvious why this is done and warrants a code comment. Just put your commit message here as a comment.

(As a rule of thumb: Explain your changes in commit messages but explain your code in comments. If code needs to be explained regardless of the circumstances of the current change, that explanation should be a comment.)
