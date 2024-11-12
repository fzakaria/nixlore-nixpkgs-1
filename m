From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Tue, 12 Nov 2024 20:19:30 +0000
Message-ID: <353490.rc1838720932@nixpkgs.nixlore.dev>
In-Reply-To: <353490.rc1837258063@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev> <353490.rc1837258063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#discussion_r1838720932
X-GitHub-Login: wolfgangwalther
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

> ShellCheck's `source` directive searches the paths relative to the "source paths", which defaults to the **current working directory** of ShellCheck.
> 
> Fortunately, we could specify the source path using the `source-path` directive for each `source` directive and use the special value `SCRIPTDIR` to represent the script's `basedir`.
> 
> See https://www.shellcheck.net/wiki/Directive

I'm not sure which problem the proposed change is supposed to solve. The current code is shorter and works well. That is, because I set `source-path=pkgs/stdenv/generic` in `.shellcheckrc` by default. This makes it much easier to keep this list in-sync with the list in `pkgs/stdenv/generic/default.nix`.

Is there anything that I am missing from your proposal?
