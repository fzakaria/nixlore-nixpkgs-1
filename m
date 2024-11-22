From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_don=E2=80=99t_set_`ulimit_-n`_in_buil?= =?utf-8?q?ds?=
Date: Fri, 22 Nov 2024 07:33:22 +0000
Message-ID: <351783.rc1853405664@nixpkgs.nixlore.dev>
In-Reply-To: <351783.r2453510879@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev> <351783.r2453510879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783#discussion_r1853405664
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -533,6 +533,16 @@ if [[ -n $__structuredAttrs ]]; then
> [...]
> +# anaemic 256 FDs by default. We use 10240 because it’s the default
> +# value of `kern.maxfilesperproc` on macOS 10.12, but this can be
> +# increased when the minimum macOS version is bumped.
> +if [[ "$(ulimit -n)" < 10240 ]]; then
> +    ulimit -S -n 10240 || true
> +fi
> +
> +

```suggestion
```
