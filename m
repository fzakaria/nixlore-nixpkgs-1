From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 16:36:52 +0000
Message-ID: <301354.rc1581275190@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.7709e10c5f70@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.7709e10c5f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581275190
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

```suggestion
    # - Lutok depends on ATF, so use one that doesn’t itself use Kyua for testing.
```

I'm not quite sure what you want the comment to read. AFAIU ATF -> Kyua -> Lutok. So, trying to turn the comments into symbols, ATF -> Kyua (Kyua -> Lutok) and Kyua -> Lutok are not by themselves enough to cause a circular dependency. I think the second bullet is alread captured by the "which" clause in the first bullet point.

From the code it does look like the circularity is Lutok depending on ATF. And the Kyua override here is just to speed things up.
