From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Thu, 22 Aug 2024 20:06:10 +0000
Message-ID: <336611.rc1727745127@nixpkgs.nixlore.dev>
In-Reply-To: <336611@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1727745127
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -52,7 +52,26 @@ lib.makeOverridable(
> [...]
> +              done
> +            }
> +
> +            traverseRename
> +          '';
>            installPhase = ''
> +            runHook preInstall
> +

Copied from https://github.com/NixOS/nixpkgs/blob/89f8fd07fb125f182ad5652eff777940e09aa5c2/pkgs/build-support/dotnet/fetchnuget/default.nix#L30-L46

Is there a reason there's two different fetchNuGet implementations that don't behave the same?
