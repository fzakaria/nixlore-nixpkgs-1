From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild-ng: validate NixOS configuration path
Date: Thu, 19 Jun 2025 22:44:44 +0000
Message-ID: <418243.rc2157736200@nixpkgs.nixlore.dev>
In-Reply-To: <418243.patch.e364976238fc@nixpkgs.nixlore.dev>
References: <418243@nixpkgs.nixlore.dev> <418243.patch.e364976238fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418243#discussion_r2157736200
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -321,14 +322,45 @@ def reexec(
> [...]
> +                To avoid corrupting your current NixOS installation, the activation will abort.
> +
> +                This could be caused by Nix bug: https://github.com/NixOS/nix/issues/13367.
> +                This is the evaluated NixOS configuration path: {path_to_config}.
> +                Change the directory to somewhere else (e.g., `cd $HOME`) before trying again.
> +
> +                If you think this is a mistake, you can set the environment variable
> +                NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM=1

Nit

```suggestion
                NIXOS_REBUILD_I_UNDERSTAND_THE_CONSEQUENCES_PLEASE_BREAK_MY_SYSTEM to 1
```

Since this is not example code - and we should  not suppose people are using Bash.
