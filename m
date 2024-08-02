From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Fri, 02 Aug 2024 14:55:03 +0000
Message-ID: <317786.rc1701963935@nixpkgs.nixlore.dev>
In-Reply-To: <317786.rc1696021955@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev> <317786.rc1696021955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1701963935
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -11,6 +11,20 @@ let
> [...]
> +
> +  # Configure script expects tools from shadow but we are not actually using
> +  # them. Instead of patching the build scripts, just add fake executables
> +  # to native build inputs. These would fail the build if called from both POSIX
> +  # shell and via native exec system call (albeit for different reasons).
> +  # https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/configure.ac#L666-L675
> +  # https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/Makefile.am#L880-L898
> +  fakeShadow = runCommand "fake-shadow" { } ''

Actually, we do indeed run `install-dirs` and get the warning because of the Nix sandbox.
```console
$ nix log nixpkgs/nixos-24.05#tpm2-tss | fgrep -C3 'Failed to create the tss user and group'
call make_tss_user_and_group
groupadd: Permission denied.
groupadd: cannot lock /etc/group; try again later.
WARNING Failed to create the tss user and group
(call make_fapi_dirs) && (call set_fapi_permissions)
chown: invalid user: 'tss:tss'
WARNING Failed to create the FAPI directories with the correct permissions
```

I’ve update the PR to patch configure.ac so we print a warning instead of aborting configure phase 😅
I’m not sure why I didn’t do that from the beginning.
