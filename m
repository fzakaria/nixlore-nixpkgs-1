From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod, linux_xanmod_latest: add update script
Date: Tue, 06 May 2025 06:54:31 +0000
Message-ID: <401636.rc2074835130@nixpkgs.nixlore.dev>
In-Reply-To: <401636.patch.6c33201bee9e@nixpkgs.nixlore.dev>
References: <401636@nixpkgs.nixlore.dev> <401636.patch.6c33201bee9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401636#discussion_r2074835130
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-xanmod.sh b/pkgs/os-specific/linux/kernel/update-xanmod.sh
> @@ -0,0 +1,88 @@
> [...]
> +            break
> +        fi
> +    fi
> +done < <(echo "$RELEASE_URLS" | jq -r)
> +
> +echo "Updating Xanmod \"$VARIANT\" from $OLD_VERSION to $NEW_VERSION ($SUFFIX)"
> +
> +URL="https://gitlab.com/api/v4/projects/xanmod%2Flinux/repository/archive.tar.gz?sha=$NEW_VERSION-xanmod1"

```suggestion
URL="https://gitlab.com/api/v4/projects/xanmod%2Flinux/repository/archive.tar.gz?sha=$NEW_VERSION-$SUFFIX"
```
