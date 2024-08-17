From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sat, 17 Aug 2024 16:23:23 +0000
Message-ID: <334286.rc1720799668@nixpkgs.nixlore.dev>
In-Reply-To: <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.patch.36459caf6823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1720799668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -249,6 +223,13 @@ let
> [...]
>        });
> 
> +
> +      fastapi = super.fastapi.overridePythonAttrs (old: rec {
> +        # Flaky test:
> +        #     ResourceWarning: Unclosed <MemoryObjectSendStream>
> +        doCheck = false;
> +      });

It seems like it’d be better to do this in the actual `fastapi` if we want to do it, rather than hacking around it for a specific downstream package?
