From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Fri, 19 Jan 2024 01:50:00 +0000
Message-ID: <281881.rc1458185383@nixpkgs.nixlore.dev>
In-Reply-To: <281881.rc1458167051@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.rc1458167051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1458185383
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfs_undelete/package.nix b/pkgs/by-name/xf/xfs_undelete/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    wrapProgram $out/bin/xfs_undelete \
> +      --prefix PATH : ${lib.makeBinPath [ tcl-8_6 ]}
> +    runHook postFixup
> +  '';

It runs fine, but it's a bit wasteful to double wrap it. `$out/bin` currently looks like this:

```
[nix-shell:~/.cache/nixpkgs-review/pr-281881-1]$ ls -la results/xfs_undelete/bin/
total 108
dr-xr-xr-x 1 root root   170 Jan  1  1970 .
dr-xr-xr-x 1 root root    28 Jan  1  1970 ..
-r-xr-xr-x 2 root root 36552 Jan  1  1970 xfs_undelete
-r-xr-xr-x 2 root root 36552 Jan  1  1970 .xfs_undelete-wrapped
-r-xr-xr-x 2 root root 16072 Jan  1  1970 .xfs_undelete-wrapped_
-r-xr-xr-x 4 root root 18811 Jan  1  1970 ..xfs_undelete-wrapped-wrapped
```

[`tclPackageHook` seems to allow you to specify extra args for the wrapper through its environment variable](https://github.com/NixOS/nixpkgs/blob/33dd4c5bc577ded23b94de0c9417cebb0ae5063e/pkgs/development/interpreters/tcl/tcl-package-hook.sh#L5), so we could probably avoid the double wrapping and still have the same effect by replacing the entire `fixupPhase` with this:

```nix
  tclWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ tcl-8_6 ]) ];
```

That should prefix both `PATH` and `TCLLIBPATH` in the same wrapper.
