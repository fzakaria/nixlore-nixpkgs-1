From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 16:32:13 +0000
Message-ID: <354733.rc1935917891@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1935875193@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1935875193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935917891
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -113,6 +113,7 @@ let
>        python = pythonPackages.python; # To the wrapper
>        wrapper = throw "The top-level xonsh package is now wrapped. Use it directly.";
>        updateScript = nix-update-script { };
> +      xontribs = import ./xontribs { inherit pythonPackages; };

Looking through this again, really the entire unwrapped xonsh should be refactored to work given the assumption it's called with the Python `callPackage`, which will alleviate this problem entirely. Doing that now.
