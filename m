From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Mon, 29 Jan 2024 17:13:40 +0000
Message-ID: <279362.c1915198335@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1915198335
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp To be clear, I was talking about UEFI drivers. You can add drivers for file systems in UEFI, e.g. with `efifs`, and I'm not aware of any such driver for encrypted storage. Yes, grub does have some LUKS support, but it's not great and I don't recommend it. To prevent evil maid attacks, you need secure boot, and you can use secure boot to verify the things on `/boot` instead of encrypting it (e.g. `ukify`, or `lanzaboote`).
