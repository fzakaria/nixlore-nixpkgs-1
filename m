From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix symlink to guest additions iso
Date: Fri, 10 May 2024 07:13:16 +0000
Message-ID: <306592.rc1596358341@nixpkgs.nixlore.dev>
In-Reply-To: <306592.rc1586779381@nixpkgs.nixlore.dev>
References: <306592@nixpkgs.nixlore.dev> <306592.rc1586779381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306592#discussion_r1596358341
X-GitHub-Login: FriedrichAltheide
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

After removing the second commit, I will approve the PR
