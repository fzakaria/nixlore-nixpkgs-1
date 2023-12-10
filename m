From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_setup-hooks/separate-debug-info.sh:_provide_`do?= =?utf-8?q?ntCompressDebugSection=E2=80=A6?=
Date: Sun, 10 Dec 2023 14:23:02 +0000
Message-ID: <273096.rc1421760193@nixpkgs.nixlore.dev>
In-Reply-To: <273096.patch.6c3bcd1d40b7@nixpkgs.nixlore.dev>
References: <273096@nixpkgs.nixlore.dev> <273096.patch.6c3bcd1d40b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273096#discussion_r1421760193
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -1,6 +1,13 @@
>  export NIX_SET_BUILD_ID=1
> -export NIX_LDFLAGS+=" --compress-debug-sections=zlib"
> -export NIX_CFLAGS_COMPILE+=" -ggdb -Wa,--compress-debug-sections"
> +export NIX_CFLAGS_COMPILE+=" -ggdb"
> +if [[ -z "${dontCompressDebugSections-}" ]]; then
> +    # Sometimes tools try to process debugging sections and fail on
> +    # unusual compression mode like `bpftool`:

Do we know of any other tools having problem with this as well, or only about bpftool?

Assuming bpftool gets fixed, I'd rather undo this additional flag, rather than keeping it around because "some tool might still need it"
