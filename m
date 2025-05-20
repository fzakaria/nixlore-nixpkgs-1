From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Tue, 20 May 2025 09:44:45 +0000
Message-ID: <409005.rc2097519211@nixpkgs.nixlore.dev>
In-Reply-To: <409005.patch.dbe1d0675699@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev> <409005.patch.dbe1d0675699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#discussion_r2097519211
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -389,15 +389,18 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s "${finalAttrs.virtualboxGuestAdditionsIso}" "$out/share/virtualbox/VBoxGuestAdditions.iso"
>    '';
>  
> -  preFixup =
> +  postFixup =

This is important, it doesn't seem to matter for `vulkan-loader`, but for `libGL` it does. I believe the explanation is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh#L4).
