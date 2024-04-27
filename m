From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 15:32:31 +0000
Message-ID: <301354.rc1581847732@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581275190@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581275190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581847732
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

Something like this?

```nix
# Avoid infinite recursions:
# - Lutok depends on ATF and Kyua for testing; but
# - ATF depends on Kyua for testing, and Kyua depends on Lutok as a build input.
# To break the cycle (ATF -> Kyua -> Lutok -> ATF and Kyua):
# - Build ATF without testing (avoiding the Kyua dependency); and
# - Build Kyua against a version of Lutok without testing (also avoiding the ATF and Kyua dependencies).
```
