From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 17:24:19 +0000
Message-ID: <322388.rc1655266864@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654690922@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654690922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1655266864
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -114,7 +126,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>      bintools = self.binutils-unwrapped;
>    };
>  
> -  cctools = self.cctools-llvm;
> +  cctools = self.cctools-port;

The changes to darwin.binutils do what cctools-llvm was doing, making it redundant. The ld64 update will drop it completely.
