From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle firmware glob patterns
Date: Sun, 03 Dec 2023 18:58:54 +0000
Message-ID: <264052.rc1413182523@nixpkgs.nixlore.dev>
In-Reply-To: <264052.patch.c8455c2ec8b3@nixpkgs.nixlore.dev>
References: <264052@nixpkgs.nixlore.dev> <264052.patch.c8455c2ec8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264052#discussion_r1413182523
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -66,8 +66,8 @@ for module in $rootModules; do
>      fi
>  done
>  
> -mkdir -p $out/lib/firmware

This breaks the systemd initrd if there is no firmware, because it relies on the `lib/firmware` directory existing, even if it is empty: https://github.com/NixOS/nixpkgs/blob/b26e132e798b1c71ddf760272ec26da5a4822cd5/nixos/modules/system/boot/systemd/initrd.nix#L402
