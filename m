From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 10:04:49 +0000
Message-ID: <328582.rc1685355841@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.9dbd5a9a9db3@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.9dbd5a9a9db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685355841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/make-bootstrap-tools.nix b/pkgs/stdenv/freebsd/make-bootstrap-tools.nix
> @@ -0,0 +1,102 @@
> [...]
> +    #   find /nix/store/###-bootstrap-archive -type f | xargs stat | grep -E 'Access: 2|File:' | paste -d ' ' - - | awk '{ print $4 " " $5 " " $6 " " $2 }' | sort -n > atimes
> +    # - manually identify the point where files have no longer been accessed after the patching phase
> +    # - use your favorite text editor to snip out the time column, the /nix/store/###-bootstrap-archive/ prefix, and the files that have not been used during bootstrap
> +    # - turn off atime if it was off before since it will degrade performance
> +    # - manually remove bin/strings from the list, since it will be used only during bootstrap
> +    # - manually remove all files under include and lib/clang/*/include from the list in order to improve forward compatibility (and since they are very small)
> +    # - plop it here
> +  ) "xargs rm -f <${./bootstrap-tools-spurious.txt}";

Would be nice if this step was not as manual as this one is, but it's just an optimization after all. Potentially this could be also made nicer using dtrace on the process group that does all the building rather than relying on atime.
