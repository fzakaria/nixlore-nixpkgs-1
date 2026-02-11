From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: 2.25 -> 2.26
Date: Wed, 11 Feb 2026 09:26:16 +0000
Message-ID: <420079.rc2792223166@nixpkgs.nixlore.dev>
In-Reply-To: <420079.rc2790578791@nixpkgs.nixlore.dev>
References: <420079@nixpkgs.nixlore.dev> <420079.rc2790578791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420079#discussion_r2792223166
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -196,9 +206,8 @@ in
>            RuntimeDirectoryMode = "0750";
>  
>            # Hardening
> -
> -          # chroot into the runtime directory
> -          RootDirectory = "%t/aesmd";
> +          # # chroot prevents the setup from locating the aesmd DynamicUser
> +          # RootDirectory = "%t/aesmd";

Sorry, the comment could be clearer. When I tested this, RootDirectory (which as I understand it, chroot's into the given directory), seemed to interact poorly with DynamicUser and prevented the service from starting properly.

EDIT: for more context, this first became an issue after NixOS updated to systemd-v257
