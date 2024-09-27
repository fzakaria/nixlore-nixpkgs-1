From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Fri, 27 Sep 2024 08:38:33 +0000
Message-ID: <337736.rc1778253892@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1773617910@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1773617910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1778253892
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -2,29 +2,42 @@
> [...]
> +      fi
> +    done
> +
> +    # --dbpath argument is needed for vulnerability scanning mode, otherwise it tries to download
> +    # the vulnerability database in the same path as the binary, which is read-only in the case of the
> +    # nix store
> +    exec @out@/libexec/${pname} \
> +      --dbpath="$HOME/.cache/sysdig-cli-scanner/" "$@"

Hey @afh, thank you for your suggestion. I started it with a grep as well to identify it `--iac` was specified, but I felt like this was a bit more flaky and could have problems if some other parameter alike would be specified. For example `--iac-something` would also match. Currently this is not a problem, and I don't think this would ever happen, but for robustness I wanted to check the actual parameters one by one with the for loop. This also avoids spawning a new command (grep) to verify if the parameter was specified.

I don't have strong opinion on this, so I would be fine with your change. If it works, it works. 

The usage of ${pname} within the /libexec/ path ensures for me that I am not making any typo, but I agree to change it to plain text instead of using the variable.
