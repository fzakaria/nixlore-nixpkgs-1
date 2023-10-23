From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Mon, 23 Oct 2023 18:09:45 +0000
Message-ID: <262982.c1775746132@nixpkgs.nixlore.dev>
In-Reply-To: <262982@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1775746132
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could just use `boot.zfs.forceImportAll = true;`, but realistically it'd be better to put a `machine.succeed("zpool export -a")` in the `Shutdown system after installation` section of the installer test script after `umount -R /mnt`. Probably means adding a `postInstallCommands` argument or something to that function?
