From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: remove `hwclock -s` invocation
Date: Tue, 26 Nov 2024 19:51:02 +0000
Message-ID: <359309.c2501794904@nixpkgs.nixlore.dev>
In-Reply-To: <359309@nixpkgs.nixlore.dev>
References: <359309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359309#issuecomment-2501794904
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I see. I didn't notice that `make-disk-image.nix` adds stuff to run under UEFI so that we can extract the resulting EFI variables:

https://github.com/NixOS/nixpkgs/blob/26bdab53b81b8a2ffdbd2e6bebb5b0da7e8914dd/nixos/lib/make-disk-image.nix#L547-L555

So the issue that @Ma27 linked is only relevant in this case because it seems to only be relevant when using qemu for UEFI.

So I think we can say that this issue is understood and merge this.
