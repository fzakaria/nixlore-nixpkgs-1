From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix editorconfig
Date: Thu, 12 Sep 2024 17:47:13 +0000
Message-ID: <341423.rc1757318096@nixpkgs.nixlore.dev>
In-Reply-To: <341423.patch.a4e4fc5d3565@nixpkgs.nixlore.dev>
References: <341423@nixpkgs.nixlore.dev> <341423.patch.a4e4fc5d3565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341423#discussion_r1757318096
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/dotnetenv/build-solution.nix b/pkgs/build-support/dotnet/dotnetenv/build-solution.nix
> @@ -31,41 +31,37 @@ stdenv.mkDerivation {
> [...]
> -	    do
> -		windowsPath=$(cygpath --windows $i)
> -		assemblySearchPaths="$assemblySearchPaths;$windowsPath"
> -
> -		addDeps $i
> -	    done
> -	fi
> +    runHook preInstall

IMO this functional change should be in a separate commit.
