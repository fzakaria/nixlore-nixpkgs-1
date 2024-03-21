From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Thu, 21 Mar 2024 02:49:57 +0000
Message-ID: <297475.rc1533182806@nixpkgs.nixlore.dev>
In-Reply-To: <297475.patch.17afbb81db5b@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev> <297475.patch.17afbb81db5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#discussion_r1533182806
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -152,6 +147,9 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
>    # release notes accordingly.
>    postInstall = ''
>      mkdir -vp $fd/FV
> +  '' + lib.optionalString (builtins.elem fwPrefix [
> +    "OVMF" "AAVMF" "RISCV_VIRT"
> +  ]) ''

This doesn't appear right to me. The fwPrefix is just being stuck on its own line in this script?
