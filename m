From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 21:56:05 +0000
Message-ID: <301354.rc1581912657@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581275190@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581275190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581912657
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutok/package.nix b/pkgs/by-name/lu/lutok/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +}:
> +
> +lib.fix (
> +  drv:
> +  let
> +    # Avoid infinite recursions:
> +    # - ATF uses Kyua for testing, which depends on Lutok; and
> +    # - Kyua depends on Lutok, so use one that doesn’t itself use Kyua for testing.

Way clearer to me at least! :+1:
