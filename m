From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Mon, 04 Nov 2024 18:26:49 +0000
Message-ID: <340763.rc1828197204@nixpkgs.nixlore.dev>
In-Reply-To: <340763.rc1828193395@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev> <340763.rc1828193395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#discussion_r1828197204
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -21,89 +33,111 @@ let
> [...]
>  
> -          This MUST be set if you set `upperdir`.
> -        '';
> +            This MUST be set if you set `upperdir`.
> +          '';
> +        };
> +
> +        underlyingDirectoriesOnRealRoot = lib.mkOption {

Hmm. I rather understand `underlyingDirectoriesOnRealRoot` as "do not automatically make these to be in the next root (i.e. `/sysroot`), but in the current ("real"?) root instead". But maybe this is my lack of English skills. If you, as a native speaker, see it that way, I'll change it back.
