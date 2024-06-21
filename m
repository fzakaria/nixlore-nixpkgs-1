From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:12:21 +0000
Message-ID: <311795.rc1648518092@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648518092
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/unpack-source.sh b/pkgs/stdenv/freebsd/unpack-source.sh
> @@ -0,0 +1,41 @@
> [...]
> +
> +    else
> +
> +        case "$fn" in
> +            *.tar.xz | *.tar.lzma | *.txz)
> +                # Don't rely on tar knowing about .xz.
> +                xz -d < "$fn" | tar xf - --warning=no-timestamp
> +                ;;

I don't think this is the case anymore. tar works (for me) fine on .xz
