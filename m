From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: init at 0-unstable-2023-12-01
Date: Thu, 04 Apr 2024 10:58:57 +0000
Message-ID: <270197.rc1551457836@nixpkgs.nixlore.dev>
In-Reply-To: <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
References: <270197@nixpkgs.nixlore.dev> <270197.patch.6f9d07551c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270197#discussion_r1551457836
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +     --prefix ANYRUN_PLUGINS : $out/lib

```suggestion
     --prefix ANYRUN_PLUGINS : $out/lib
     --suffix XDG_DATA_DIRS: $out/share
```
```
=> ./result/bin/anyrun 
Failed to load custom CSS: <broken file>:1:0Failed to import: Error opening file /etc/anyrun/style.css: No such file or directory
Error reading applications plugin config: No such file or directory (os error 2)
Error reading directory /nix/store/c87saxq67wg8fwjn9cm9ahgapb09r87b-anyrun-0-unstable-2023-12-01/share: No such file or directory (os error 2)
Error reading directory /nix/store/8gdcfdqnj9rfbk2833vpbqbj6wc0vpvr-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0: No such file or directory (os error 2)
Error reading directory /nix/store/lk8kgif9ynk1l6aiqnbvzvys83n0h956-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41: No such file or directory (os error 2)
Error reading directory /home/aleksana/.nix-profile/share: No such file or directory (os error 2)
Error reading directory /nix/profile/share: No such file or directory (os error 2)
Error reading directory /home/aleksana/.local/state/nix/profile/share: No such file or directory (os error 2)
Error reading directory /nix/var/nix/profiles/default/share: No such file or directory (os error 2)
```
