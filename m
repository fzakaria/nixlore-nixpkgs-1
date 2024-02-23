From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 23 Feb 2024 06:48:02 +0000
Message-ID: <290684.rc1500262400@nixpkgs.nixlore.dev>
In-Reply-To: <290684.rc1499946550@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev> <290684.rc1499946550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#discussion_r1500262400
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -46,30 +50,57 @@ let
>      nugetDeps = packages;
>    } else null;
>  
> +  _icu = if stdenv.isDarwin then darwin.ICU else icu;

It doesn't 'just work' with `icu` (same error).  I'll have to git into how ICU loads data to know why exactly.
