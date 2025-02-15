From: "micha4w" <micha4w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sat, 15 Feb 2025 20:19:11 +0000
Message-ID: <286672.c2661087177@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2661087177
X-GitHub-Login: micha4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been quite happy with something like this
```nix
        extraInstallCommands = ''
          default_cfg=$(${pkgs.coreutils}/bin/cat /boot/loader/loader.conf | ${pkgs.gnugrep}/bin/grep default | ${pkgs.gawk}/bin/awk '{print $2}')
          tmp=$(${pkgs.coreutils}/bin/mktemp -d)

          ${pkgs.coreutils}/bin/echo -ne "$default_cfg\0" | ${pkgs.iconv}/bin/iconv -f utf-8 -t utf-16le > $tmp/efivar.txt

          ${pkgs.efivar}/bin/efivar -n 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f-LoaderEntryLastBooted -w -f $tmp/efivar.txt
          ${pkgs.systemd}/bin/bootctl set-default @saved
        '';
```
(Setting the `LoaderEntryLastBooted` to the new generation, this will make the new generation be booted into)
