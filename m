From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Fri, 27 Sep 2024 09:07:19 +0000
Message-ID: <337736.rc1778292559@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1773617910@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1773617910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1778292559
X-GitHub-Login: afh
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

Thanks for taking a look, @tembleking, I had hoped that the `-w` flag on grep would prevent `--iac` from matching on `--iac-something` unfortunately it does not ☹️ 

I see your point and spawning an extra command, vs. checking the options in "pure" shell. Please keep it as it is now, my suggestion can be viewed as somewhat of a premature optimization that almost optimizes one thing but at too great of a cost on another.
