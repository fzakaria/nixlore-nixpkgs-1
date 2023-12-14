From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Thu, 14 Dec 2023 10:50:16 +0000
Message-ID: <267666.rc1426556980@nixpkgs.nixlore.dev>
In-Reply-To: <267666.rc1426478986@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev> <267666.rc1426478986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#discussion_r1426556980
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -53,19 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
>      + lib.optionalString hostCpuOnly "-host-cpu-only"
>      + lib.optionalString nixosTestRunner "-for-vm-tests"
>      + lib.optionalString toolsOnly "-utils";
> -  version = "8.1.3";
> +  version = "8.2.0-rc3";
>  
>    src = fetchurl {

No.  First, building releases is what the release tarballs are for, and second, why would we use a mirror and not the actual upstream repository on GitLab?

Edit: to expand, the tarball includes certain dependencies and other things that aren't stored in the git repository.  Building QEMU offline from the git repo is not easy.
