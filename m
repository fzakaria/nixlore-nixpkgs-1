From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Tue, 24 Sep 2024 15:45:05 +0000
Message-ID: <337736.rc1773617910@nixpkgs.nixlore.dev>
In-Reply-To: <337736.patch.f7d992d6dde3@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.patch.f7d992d6dde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1773617910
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

How about the following, @tembleking? It avoids looping over the given args and use of superfluous `pname`.
```suggestion
    if [ $(echo "$@" | grep -wc "--iac") -eq 0 ]; then
      # --dbpath argument is needed for vulnerability scanning mode, otherwise it tries to download
      # the vulnerability database in the same path as the binary, which is read-only in the case of the
      # nix store
      exec @out@/libexec/sysdig-cli-scanner \
      -  -dbpath="$HOME/.cache/sysdig-cli-scanner/" "$@"
    else
      # We must not pass --dbpath to the cli in case it has been called with --iac
      # IaC Scanning does not make use of the vulnerability database
      exec @out@/libexec/sysdig-cli-scanner "$@"
    fi
```
