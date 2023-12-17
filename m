From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapRustcWith: allow --sysroot to be overridden
Date: Sun, 17 Dec 2023 10:28:16 +0000
Message-ID: <274853.rc1429117053@nixpkgs.nixlore.dev>
In-Reply-To: <274853.rc1428983137@nixpkgs.nixlore.dev>
References: <274853@nixpkgs.nixlore.dev> <274853.rc1428983137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274853#discussion_r1429117053
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh b/pkgs/build-support/rust/rustc-wrapper/rustc-wrapper.sh
> @@ -1,6 +1,14 @@
>  #!@shell@
>  
> -extraBefore=(@sysroot@)
> +defaultSysroot=(@sysroot@)
> +
> +for arg; do
> +    if [ "$arg" = --sysroot ]; then
> +        defaultSysroot=()

I'd rather not break, because we'll probably want to add other flags here in the future.  Given that, it should probably be a `case` rather than an `if` though.  I'll change that.
