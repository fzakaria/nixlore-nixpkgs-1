From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapRustcWith: allow --sysroot to be overridden
Date: Sun, 17 Dec 2023 01:43:39 +0000
Message-ID: <274853.rc1428983137@nixpkgs.nixlore.dev>
In-Reply-To: <274853.patch.1200bc20418e@nixpkgs.nixlore.dev>
References: <274853@nixpkgs.nixlore.dev> <274853.patch.1200bc20418e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274853#discussion_r1428983137
X-GitHub-Login: dblsaiko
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

```suggestion
    if [[ "$arg" = --sysroot ]]; then
        defaultSysroot=()
        break
```

absolutely nitpicking here btw
