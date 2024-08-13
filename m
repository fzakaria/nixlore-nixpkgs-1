From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 21:12:38 +0000
Message-ID: <334473.c2287147109@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#issuecomment-2287147109
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.... Well, in theory we could modify the regex to something more complicated like `(.+?)(\+\d(-\d)?)?` to match the name followed by an optional boot count like `+2-1`, so that `+` can be in the specialisation name, because [the boot loader specification](https://uapi-group.org/specifications/specs/boot_loader_specification/) technically says that's allowed. But the actual implementation [in systemd-boot](https://github.com/systemd/systemd/blob/c5903cde63bb21a37c3e841c160d1fa060ccf7f2/src/boot/efi/util.c#L423) would bug out if you had such a boot entry file name; the linked code would see the first `+`, fail to parse a boot count, and miss the real boot count later in the name.
