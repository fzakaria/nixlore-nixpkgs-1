From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 21:25:43 +0000
Message-ID: <272380.rc1660311065@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2150198168@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2150198168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660311065
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,147 @@
> [...]
> +  trap "kill '$MITM_CACHE_PID'" SIGINT SIGTERM ERR EXIT
> +  export MITM_CACHE_CERT_DIR="$PWD"
> +  export MITM_CACHE_CA="$MITM_CACHE_CERT_DIR/ca.cer"
> +  popd
> +  useBwrap="''${USE_BWRAP:-${toString useBwrap}}"
> +  nixShell="$(${coreutils}/bin/mktemp --suffix=.nix)"
> +  trap "${coreutils}/bin/rm -f '$nixShell'" SIGINT SIGTERM ERR EXIT
> +  echo "${code'}" > "$nixShell"

You could evaluate first, outside the sandbox.

```suggestion
  echo "${code'}" > "$nixShell"
  nixShellDrv=$(nix-instantiate "$nixShell")
```

That should do the trick, but you could simplify it further by performing the second evaluation immediately:

```suggestion
  nixShellDrv="${builtins.unsafeDiscardOutputDependency pkg.drvPath}"
```

`pkg` would be a new parameter that replaces `code` and `attrPath`, though you could keep them around for a while to make the out-of-tree migration easier.
