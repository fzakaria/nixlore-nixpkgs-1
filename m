From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix symlink to guest additions iso
Date: Wed, 01 May 2024 20:15:00 +0000
Message-ID: <306592.rc1586779381@nixpkgs.nixlore.dev>
In-Reply-To: <306592.patch.331d80d9e534@nixpkgs.nixlore.dev>
References: <306592@nixpkgs.nixlore.dev> <306592.patch.331d80d9e534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306592#discussion_r1586779381
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -251,7 +251,11 @@ in stdenv.mkDerivation {
>  
>      mkdir -p "$out/share/virtualbox"
>      cp -rv src/VBox/Main/UnattendedTemplates "$out/share/virtualbox"
> -    ln -s "${virtualboxGuestAdditionsIso}/VBoxGuestAdditions_${version}.iso" "$out/share/virtualbox/VBoxGuestAdditions.iso"
> +    ln -s "${virtualboxGuestAdditionsIso}" "$out/share/virtualbox/VBoxGuestAdditions.iso"
> +    if ! [[ -f "$out/share/virtualbox/VBoxGuestAdditions.iso" ]]; then

Is this really needed?
