From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 23 Mar 2025 17:19:11 +0000
Message-ID: <387625.rc2009171265@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1986125627@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1986125627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r2009171265
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +            ProtectKernelTunables = lib.mkDefault true;
> +            ProtectKernelModules = lib.mkDefault true;
> +            ProtectControlGroups = lib.mkDefault true;
> +            ProtectProc = lib.mkDefault "invisible";
> +            RestrictNamespaces = lib.mkDefault true;
> +            RestrictRealtime = lib.mkDefault true;
> +            RestrictSUIDSGID = lib.mkDefault true;
> +            ExecPaths = [ "/nix/store" ];

I wonder if the dynamic linker needs to be in a directory that's permitted to be executed as well. You can probably figure this out in detail with `strace`, or by enabling systemd debug logging.

It should be noted that only 4 other services in nixpkgs even attempt this, and they all just permit the full nix store. Notably one uses `builtins.storeDir`, which is probably a better idea.

I do think even just that buys us *something*, as it's much easier to shuffle binaries that should not be executed to anywhere else on the system, even if more granular access would be cool.

This list should probably not include the wrappers, though, afaik `crowdsec` doesn't call out to any such? Hell, the service sets `RestrictSUIDGUID`.
