From: "kampffrosch94" <kampffrosch94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.sh: line 5: mktemp: command not found
Date: Fri, 20 Oct 2023 13:29:12 +0000
Message-ID: <262266.c1772743499@nixpkgs.nixlore.dev>
In-Reply-To: <262266@nixpkgs.nixlore.dev>
References: <262266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262266#issuecomment-1772743499
X-GitHub-Login: kampffrosch94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably related to #241356 

yeah I have that bit from the zfs install too
worked around it for now by just doing
```nix
  boot.loader.grub.extraInstallCommands = ''
    ESP_MIRROR=$(${pkgs.coreutils}/bin/mktemp -d)
    ${pkgs.coreutils}/bin/cp -r /boot/efi/EFI $ESP_MIRROR
    for i in /boot/efis/*; do
     ${pkgs.coreutils}/bin/cp -r $ESP_MIRROR/EFI $i
    done
    ${pkgs.coreutils}/bin/rm -rf $ESP_MIRROR
  '';
```
