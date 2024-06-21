From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:44:08 +0000
Message-ID: <311795.rc1648552434@nixpkgs.nixlore.dev>
In-Reply-To: <311795.rc1648518092@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.rc1648518092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648552434
X-GitHub-Login: rhelmot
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

This function is adapted from stdenv/generic/setup.sh _defaultUnpack but made to work with BSD cp, which can handle the nuances of BSD filesystem attributes a lot better. iirc some packages simply won't unpack without overriding the basic unpacker. The verbiage on the comment from the origin seems to have changed since I copied it but it says the same thing.
