From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 00:51:49 +0000
Message-ID: <305538.rc1597528552@nixpkgs.nixlore.dev>
In-Reply-To: <305538.r2051272158@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.r2051272158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597528552
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/cyrus-cli b/pkgs/by-name/cy/cyrus-imapd/cyrus-cli
> @@ -0,0 +1,80 @@
> [...]
> +	if [ -n "${1}" ]; then
> +	    exec man ${1}
> +	else
> +	    usage
> +        fi
> +	exit 1
> +	;;
> +esac

```suggestion
case "${COMMAND}" in
    help|--help)
        if [ -n "${1}" ]; then
            exec man ${1}
        else
            usage
        fi
        exit 1
        ;;
esac
```
