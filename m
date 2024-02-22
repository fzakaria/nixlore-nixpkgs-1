From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Thu, 22 Feb 2024 21:17:05 +0000
Message-ID: <290684.rc1499946550@nixpkgs.nixlore.dev>
In-Reply-To: <290684.patch.26c3d6878a3c@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev> <290684.patch.26c3d6878a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#discussion_r1499946550
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -46,30 +50,57 @@ let
>      nugetDeps = packages;
>    } else null;
>  
> +  _icu = if stdenv.isDarwin then darwin.ICU else icu;

Does this work the nixpngs icu package on Darwin, or does it have to use darwin.ICU? darwin.ICU is pretty old, and I’d like to deprecate and remove it eventually (since almost nothing uses it). If .NET needs it for ABI reasons, I can look at what it would take to fix it like I did libiconv.
