From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:20:12 +0000
Message-ID: <301354.rc1581583322@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581275190@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581275190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581583322
X-GitHub-Login: reckenrode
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

ATF and Lutok depend on Kyua for testing. Lutok depends on ATF and Kyua for testing. Kyua has a hard dependency on Lutok and depends on ATF for testing. Everything that depends on things for testing runs autotools to generate their configure scripts, which means the check inputs have to be build inputs for their autoconf macros.

The overrides are meant to break the cycle and avoid running the Kyua test suite four times in the bootstrap.
