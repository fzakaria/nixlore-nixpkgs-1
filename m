From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:22:34 +0000
Message-ID: <317772.rc1630544062@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630528930@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630528930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630544062
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -8,7 +8,16 @@
> [...]
> +  outPath = (import ../../lib).cleanSource ../..;
> +  revCount = 1234;
> +  shortRev = "abcdef";
> +  revision = "0000000000000000000000000000000000000000";
> +  legacyPackages.${system} = import ../.. {
> +    inherit system;
> +  };
> +}

I have no idea. It might not be necessary? Kinda hard to tell with how `release-lib` and `release` works. I'll remove it and see what happens. Could be like what I mentioned earlier, leftovers from trying to fix stuff.
