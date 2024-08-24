From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Sat, 24 Aug 2024 04:57:44 +0000
Message-ID: <336611.rc1729741776@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727745127@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727745127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1729741776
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

Sounds good, seems to work fine on my end, is there a convenient way to check if this breaks other packages?
