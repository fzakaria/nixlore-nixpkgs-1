From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqld: 0.17.2 -> 0.24.18
Date: Sat, 24 Aug 2024 13:59:40 +0000
Message-ID: <336887.rc1729995841@nixpkgs.nixlore.dev>
In-Reply-To: <336887.patch.3dbf96ec913f@nixpkgs.nixlore.dev>
References: <336887@nixpkgs.nixlore.dev> <336887.patch.3dbf96ec913f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336887#discussion_r1729995841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/sqld/default.nix b/pkgs/servers/sql/sqld/default.nix
> @@ -1,35 +1,45 @@
> [...]
> +      "hyper-rustls-0.24.1" = "sha256-dYN42bnbY+4+etmimrnoyzmrKvCZ05fYr1qLQFvzRTk=";
> +      "rheaper-0.2.0" = "sha256-u5z6J1nmUbIQjDDqqdkT0axNBOvwbFBYghYW/r1rDHc=";
> +      "s3s-0.10.1-dev" = "sha256-y4DZnRsQzRNsCIp6vrppZkfXSP50LCHWYrKRoIHYPik=";
>      };
>    };
>  
>    nativeBuildInputs = [
> +    cmake

What's this for?  This usually indicates a vendored C/C++ library is being built, which we usually don't want (it's better to get the library from Nixpkgs).
