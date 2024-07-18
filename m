From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: handle mountpoints on top of /etc when switching
Date: Thu, 18 Jul 2024 16:55:38 +0000
Message-ID: <328221.rc1683200277@nixpkgs.nixlore.dev>
In-Reply-To: <328221.patch.6abbe725ca15@nixpkgs.nixlore.dev>
References: <328221@nixpkgs.nixlore.dev> <328221.patch.6abbe725ca15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328221#discussion_r1683200277
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -247,6 +247,31 @@ in
> [...]
> +                touch "$tmpMountPoint"
> +              elif [[ -d "$mountPoint" ]]; then
> +                mkdir -p "$tmpMountPoint"
> +              fi
> +            '' else ''
> +              if [[ ! -e "$tmpMountPoint" ]]; then
> +                echo "Skipping undeclared mountpoint in environment.etc: $mountPoint"
> +                umount "$mountPoint"

```suggestion
```
