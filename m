From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Mon, 11 Nov 2024 22:09:03 +0000
Message-ID: <353490.rc1837258063@nixpkgs.nixlore.dev>
In-Reply-To: <353490.patch.096a3e4da75a@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev> <353490.patch.096a3e4da75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#discussion_r1837258063
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/stdenv.sh b/pkgs/stdenv/generic/stdenv.sh
> @@ -0,0 +1,63 @@
> [...]
> +# shellcheck source=../../build-support/setup-hooks/prune-libtool-files.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/reproducible-builds.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
> +. /dev/null
> +# shellcheck source=../../build-support/setup-hooks/strip.sh
> +. /dev/null

ShellCheck's `source` directive searches the paths relative to the "source paths", which defaults to the **current working directory** of ShellCheck.

Fortunately, we could specify the source path using the `source-path` directive for each `source` directive and use the special value `SCRIPTDIR` to represent the script's `basedir`.

See https://www.shellcheck.net/wiki/Directive

```suggestion
# shellcheck source-path=SCRIPTDIR
# shellcheck source=setup.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=audit-tmpdir.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=compress-man-pages.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=make-symlinks-relative.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=move-docs.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=move-lib64.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=move-sbin.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=move-systemd-user-units.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=multiple-outputs.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=patch-shebangs.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=prune-libtool-files.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=reproducible-builds.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=set-source-date-epoch-to-latest.sh
. /dev/null
# shellcheck source-path=SCRIPTDIR/../../build-support/setup-hooks
# shellcheck source=strip.sh
. /dev/null
```
