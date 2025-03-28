From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Fri, 28 Mar 2025 17:53:50 +0000
Message-ID: <393381.rc2019101194@nixpkgs.nixlore.dev>
In-Reply-To: <393381.rc2014070688@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev> <393381.rc2014070688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#discussion_r2019101194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -54,19 +54,46 @@
>    } ''
>      echo "Checking:"
>      printf '%s\n' "$assertion"
> -    if ! diffoscope --no-progress --text-color=always --exclude-directory-metadata=no -- "$actual" "$expected"
> +    # --exclude-directory-metadata=yes: This reports false positives such as the internal directory sizes,
> +    # so we work around this by excluding the directory metadata, and then checking the executable bits later.

Thank you. I've forwarded this to `nix`, https://github.com/NixOS/nix/issues/12786
