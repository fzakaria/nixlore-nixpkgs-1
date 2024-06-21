From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Fri, 21 Jun 2024 07:24:14 +0000
Message-ID: <311795.rc1648529993@nixpkgs.nixlore.dev>
In-Reply-To: <311795.r2131922338@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev> <311795.r2131922338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#discussion_r1648529993
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/bootstrap-files.nix b/pkgs/stdenv/freebsd/bootstrap-files.nix
> @@ -0,0 +1,105 @@
> [...]
> +    #   find /nix/store/###-bootstrap-archive -type f | xargs stat | grep -E 'Access: 2|File:' | paste -d ' ' - - | awk '{ print $4 " " $5 " " $6 " " $2 }' | sort -n > atimes
> +    # - manually identify the point where files have no longer been accessed after the patching phase
> +    # - use your favorite text editor to snip out the time column, the /nix/store/###-bootstrap-archive/ prefix, and the files that have not been used during bootstrap
> +    # - turn off atime if it was off before since it will degrade performance
> +    # - manually remove from the list the following; they are not marked as atime'd even though they are used
> +    #   - bin/strings           # used only during bootstrap
> +    # - plop it here
> +  ) "xargs rm -f <${./bootstrap-files-spurious.txt}";

```suggestion
  ) "xargs rm -f < <(grep -v '\<include/' ${./bootstrap-files-spurious.txt}");
```
maybe leaving the header files alone makes this slightly more robust? adds 19M/1.9M uncompressed / compressed. idk. mostly saying this because i see that include/{stddef,stdbool}.h are in the spurious list.
