From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:30:28 +0000
Message-ID: <330457.rc2370233240@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370233240
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/verify.nix b/pkgs/build-support/fetchgit/verify.nix
> @@ -0,0 +1,89 @@
> [...]
> +        openssh
> +        gpgWithKeys
> +      ];
> +      inherit verifyCommit verifyTag leaveDotGit;
> +    }
> +    ''
> +      gpgWithKeys -k
> +      if test "$verifyCommit" == 1; then

`test "$verifyCommit" == 1` feels very fragile to me: it only works because `runCommand` converts `true` to the string `1` and `false` to the null string.

I'd much prefer `[[ "$verifyCommit" ]]`.  Which does depend on `false` becoming the null string, but that's (IME) a much more common shell idiom, so I think is much more likely to hold indefinitely.
