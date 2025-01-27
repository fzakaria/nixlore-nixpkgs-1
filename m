From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris can't run games with ProtonGE installed from ProtonUpQt
Date: Mon, 27 Jan 2025 14:35:37 +0000
Message-ID: <372422.c2615930759@nixpkgs.nixlore.dev>
In-Reply-To: <372422@nixpkgs.nixlore.dev>
References: <372422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372422#issuecomment-2615930759
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> symlink `~/.local/share/lutris/runtime/umu/umu-run` to the umu-run binary that you installed from nixpkgs and it will work

If so, then it sounds like the lutris package needs some changes so that it uses the `umu-launcher` from nixpkgs. I'm not familiar with lutris, but I assume it is downloading umu-launcher itself.

It may also be enough to have the lutris package run in an FHS environment. Or add the relevant dependencies to its FHS environment if it is already running in one.

> I thought I linked to the binary from nixpkgs but it was actually from the upstream flake. The flake [Open-Wine-Components/umu-launcher](https://github.com/Open-Wine-Components/umu-launcher?tab=readme-ov-file&rgh-link-date=2025-01-27T14%3A02%3A06.000Z#nixos) works but the one from nixpkgs doesn't.

There's two differences between the umu-launcher in nixpkgs and the upstream flake:

#### 1. Packaging

There's ongoing work to remove this difference. To rule it out, you can test against [this PR](https://github.com/Open-Wine-Components/umu-launcher/pull/345).

E.g. with the following flake input:

```
inputs.umu.url = "github:MattSturgeon/umu-launcher?dir=packaging/nix"
```

#### 2. Version

Nixpkgs packages version 1.1.4 (the latest release). However that version was [released](https://github.com/Open-Wine-Components/umu-launcher/releases/tag/1.1.4) ~2.5 months ago.

The upstream flake packages the very latest git snapshot. So it seems likely that some games or proton versions may need a newer umu-launcher version than 1.1.4.
