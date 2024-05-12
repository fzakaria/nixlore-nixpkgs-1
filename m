From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 00:54:02 +0000
Message-ID: <305538.rc1597528754@nixpkgs.nixlore.dev>
In-Reply-To: <305538.r2051272158@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.r2051272158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597528754
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/cyrus-cli b/pkgs/by-name/cy/cyrus-imapd/cyrus-cli
> @@ -0,0 +1,80 @@
> [...]
> +    elif [ "${COMMAND}" = "check" ]; then
> +	COMMAND="chk_cyrus"
> +    else
> +	echo "ERROR: ${COMMAND}: Unknown command or command not installed"
> +	echo
> +	usage
> +    fi
> +fi

```suggestion
if [ ! -f "${CYRUS_BINPATH}/${COMMAND}" ]; then
    if [ -f "${CYRUS_BINPATH}/cyr_${COMMAND}" ]; then
        COMMAND="cyr_${COMMAND}"
    elif [ -f "${CYRUS_BINPATH}/ctl_${COMMAND}" ]; then
        COMMAND="ctl_${COMMAND}"
    elif [ "${COMMAND}" = "check" ]; then
        COMMAND="chk_cyrus"
    else
        echo "${RUNNAME}: ${COMMAND}: unknown command"
        usage
    fi
fi
```
