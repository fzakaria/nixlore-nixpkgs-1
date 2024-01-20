From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Sat, 20 Jan 2024 08:44:23 +0000
Message-ID: <276547.rc1460303122@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1459990780@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1459990780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1460303122
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        ];
> +        BindPaths = [
> +          cfg.downloadDirectory
> +        ];
> +
> +        # Hardening options
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;

I did not experience any issues while testing the module.

IIRC, it's very rare to encounter JITing in Python outside of some specific ML packages.

But I can remove it if you'd rather, it's probably not the most useful hardening option.
