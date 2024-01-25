From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Handle too-long tmpdir paths on macOS
Date: Thu, 25 Jan 2024 13:22:28 +0000
Message-ID: <283406.rc1466373673@nixpkgs.nixlore.dev>
In-Reply-To: <283406.patch.3dbf54decb8c@nixpkgs.nixlore.dev>
References: <283406@nixpkgs.nixlore.dev> <283406.patch.3dbf54decb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283406#discussion_r1466373673
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -407,6 +407,16 @@ fi
> [...]
> +# macOS sets the TMPDIR to /var/folders/ab/abcdef.../A as a per-user setting
> +# to improve security. However, this does not play well with SSH control paths:
> +# unix_listener: path "/var/folders/ab/abcdef.../T/nixos-rebuild...." too long
> +# for Unix domain socket
> +# Unset TMPDIR in this case
> +
> +if [[ ${#tmpDir} -ge 60 ]]; then
> +    tmpDir=$(TMPDIR='' mktemp -t -d nixos-rebuild.XXXXXX)

This destroys the old `tmpDir` value without cleanup.
```suggestion
    rmdir $tmpDir
    tmpDir=$(TMPDIR='' mktemp -t -d nixos-rebuild.XXXXXX)
```
