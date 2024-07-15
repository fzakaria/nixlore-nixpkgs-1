From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 14:09:09 +0000
Message-ID: <327363.rc1677894400@nixpkgs.nixlore.dev>
In-Reply-To: <327363.rc1677836889@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev> <327363.rc1677836889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#discussion_r1677894400
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "birdtray";
> +  version = "1.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "gyunaev";
> +    repo = pname;

btw I already made this argument months ago in https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1876291525 and have sent a treewide for fixing [a similar (but in that case, objectively wrong use of pname)](https://github.com/NixOS/nixpkgs/pull/326683) but apparently the first case is controversial, and I'd rather litigate that in a treewide than individual PRs at this point
