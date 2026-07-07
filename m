From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: fix when using nixos-rebuild build-vm-with-bootloader
Date: Tue, 07 Jul 2026 12:25:55 +0000
Message-ID: <299474.c4903766085@nixpkgs.nixlore.dev>
In-Reply-To: <299474@nixpkgs.nixlore.dev>
References: <299474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299474#issuecomment-4903766085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that I really understand what this code does. Could you give a bit more context?

IIUC, `boot.initrd.secrets` should normally contain references (i.e. strings) to files to be copied into the initrd impurely (grub and systemd boot are installed by a script). 

However some bootloaders don't support this, in which case Nix paths literals (i.e. unquoted) must be used, so they will be copied to the Nix store and become accessibile during the build of the bootloader. I think this is the case of `nixos-rebuild build-vm-with-bootloader`.

So, since initrd-ssh is populating `boot.initrd.secrets` automatically, it should make sure these files are not strings, but paths. However, I'm not sure I understand why it needs to forcefully copy them, I thought it would happen automatically when converting the path to a string (like `${./path}`).
