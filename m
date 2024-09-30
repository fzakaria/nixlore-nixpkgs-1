From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: ensure that NIX_SSL_CERT_FILE is readable before using it
Date: Mon, 30 Sep 2024 07:52:29 +0000
Message-ID: <345322.rc1780603302@nixpkgs.nixlore.dev>
In-Reply-To: <345322.patch.b0ba60107cc7@nixpkgs.nixlore.dev>
References: <345322@nixpkgs.nixlore.dev> <345322.patch.b0ba60107cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345322#discussion_r1780603302
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/setup-hook.sh b/pkgs/data/misc/cacert/setup-hook.sh
> @@ -1,4 +1,14 @@
> [...]
> +    echo "cacert/setup-hook: inheriting existing NIX_SSL_CERT_FILE $NIX_SSL_CERT_FILE" >&2
> +  fi
> +else
> +  if test -n "$NIX_SSL_CERT_FILE"; then
> +    echo "cacert/setup-hook: NIX_SSL_CERT_FILE in environment $NIX_SSL_CERT_FILE cannot be read; overriding" >&2
> +  fi
> +  export NIX_SSL_CERT_FILE="@out@/etc/ssl/certs/ca-bundle.crt"
> +fi

I was thinking of this:

```
export NIX_SSL_CERT_FILE="${NIX_SSL_CERT_FILE:-@out@/etc/ssl/certs/ca-bundle.crt}"
if test ! -r "$NIX_SSL_CERT_FILE"; then
  echo "cacert/setup-hook: NIX_SSL_CERT_FILE in environment $NIX_SSL_CERT_FILE cannot be read; overriding" >&2
  export NIX_SSL_CERT_FILE="@out@/etc/ssl/certs/ca-bundle.crt"
fi
```

It's still a bit of duplication, but at least there's no edge cases around e.g. testing an empty file when NIX_SSL_CERT_FILE isn't set.
