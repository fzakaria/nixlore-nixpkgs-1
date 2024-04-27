From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 11:25:57 +0000
Message-ID: <301354.rc1581809645@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581275190@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581275190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581809645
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

```
# - ATF uses Kyua for testing, which depends on Lutok; and
Symbolically: ATF -T-> Kyua, Kyua -> Lutok
# - Kyua depends on Lutok, so use one that doesn’t itself use Kyua for testing.
Symbolically: Kyua -> Lutok, (Kyua -T-> Kyua, not sure but I think this is what the part after the comma means?)
```

So we go from ATF needs Kyua, Kyua needs Lutok to Kyua needs Lutok, so Kyua needs Kyua.
That's a non sequitur conclusion as far as I can tell.
This comment is only about what the comment says, not about the actual facts that there are indeed circular dependencies here.

Reading the code ATF depends on Kyua (for testing).
Kyua depends on ATF (for testing) and Lutok.
Lutok depends on ATF and Kyua (for testing).
So I think the comment could just summarize the cycle as ATF -> Kyua -> Lutok -> ATF but it's up to you to what detail you want to do that. It's just that in the current state it doesn't actually point out the circularity.
