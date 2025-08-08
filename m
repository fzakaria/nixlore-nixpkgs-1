From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 08 Aug 2025 21:15:30 +0000
Message-ID: <291750.c3169322255@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-3169322255
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When did NixOS ISOs stop working with Ventoy? I tested NixOS 25.05 in Ventoy this week, and that worked. I will be sad if it stops working.

@bjornfor They never worked *reliably* with Ventoy. The hook it uses to inject its software in our initrd often fails, seemingly depending on the specific build of the ISO you use rather than any runtime details. IIRC it basically ends up putting its udev rules (which call its small OS's-worth of binaries to set things up in a cursed way) into the wrong directory, probably because the hashes in nix store path names effectively randomizes their order on every build.

systemd stage 1 just makes this problem more likely to occur, probably because we don't do the same `extraUtils` thing that scripted stage 1 did, so we end up with a lot more top level paths in the initrd's nix store.

I [*can fix this*](https://github.com/NixOS/nixpkgs/compare/master...ElvishJerricco:nixpkgs:iso-ventoy) by using Ventoy's custom boot protocol. Tbh it's a relatively sane protocol, except that by default it wants us to scan `/dev/mem` on legacy BIOS platforms because Windows 7 ISOs break when it passes info in as an ACPI table; so that part's pretty cursed. Overall though it's much more sane than the hook it uses for ISOs not employing the protocol. But AFAICT no other distro implements this protocol in their ISOs, and it's a lot of added code to nixpkgs, so I'm not exactly eager to actually add it.
