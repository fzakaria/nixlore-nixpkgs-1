From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 18:18:00 +0000
Message-ID: <309911.rc1594456239@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594456239
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kexec.nix b/nixos/modules/system/boot/kexec.nix
> @@ -19,13 +22,12 @@
> [...]
> -            echo "Loading NixOS system via kexec."
> -            exec kexec --load $p/kernel --initrd=$p/initrd --append="$(cat $p/kernel-params) init=$p/init"
> +            for p in /run/next-system /run/current-system; do
> +              if [[ -d $p ]]; then
> +                echo "Loading NixOS system via kexec."
> +                exec kexec --load $p/kernel --initrd=$p/initrd --append="$(cat $p/kernel-params) init=$p/init"
> +              fi
> +            done

I don't think we should mess with kexec at all in this PR. It's actually got some problems as is and this is only going to make it more confusing.
