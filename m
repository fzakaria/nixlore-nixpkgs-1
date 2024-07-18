From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: handle mountpoints on top of /etc when switching
Date: Thu, 18 Jul 2024 16:51:17 +0000
Message-ID: <328221.rc1683195179@nixpkgs.nixlore.dev>
In-Reply-To: <328221.patch.6abbe725ca15@nixpkgs.nixlore.dev>
References: <328221@nixpkgs.nixlore.dev> <328221.patch.6abbe725ca15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328221#discussion_r1683195179
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -247,6 +247,32 @@ in
>            --options lowerdir=$tmpMetadataMount::${config.system.build.etcBasedir},${etcOverlayOptions} \
>            $tmpEtcMount
>  
> +        # Before moving the new /etc overlay under the old /etc, we have to
> +        # move mounts on top of /etc to the new /etc mountpoint.
> +        findmnt /etc --submounts --list --noheading --kernel --output TARGET | while read -r mountPoint; do
> +          echo "$mountPoint"

this should go
```suggestion
```
