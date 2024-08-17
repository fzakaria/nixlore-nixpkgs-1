From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sat, 17 Aug 2024 19:17:11 +0000
Message-ID: <334286.rc1720821040@nixpkgs.nixlore.dev>
In-Reply-To: <334286.rc1720799668@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev> <334286.rc1720799668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#discussion_r1720821040
X-GitHub-Login: nh2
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

I do not know whether it's flaky in general or only in this overridden package set. I've added a comment for that now.

I only observed it in this package set, not sure whether that justifies disabling tests also for normal `fastapi`.
