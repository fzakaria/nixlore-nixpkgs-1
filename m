From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Thu, 25 Jan 2024 06:58:17 +0000
Message-ID: <282795.c1909461856@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#issuecomment-1909461856
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped through nixpkgs and found all these services that are at least suspicious still since #258680.

- `tarsnap-restore-${name}`
- `errbot`
- `alertmanager-irc-replay`
- `sachet`
- `kea-ctrl-agent`
- `bitwarden-directory-connector-cli.timer`
- `lifecycled-queue-cleaner.timer`

I also found some other things which aren't related to #258680, but seemed worth noting while I was grepping passed them. All of these pull in `network-online.target` but aren't ordered after it like they almost certainly should be.

- `dnscrypt-proxy2`
- `pptpd`
- `xl2tpd`
- `zerotierone`
- `amazon-init`
- `tests/jool.nix`
- `beam.section.md` - *documents* pulling in `network-online.target` but not ordering after it.
- `samba.target`

And these ones are `wantedBy = ["network-online.target"]`, when they should probably be consumers of `network-online` instead of part of it.

- `lifecycled` (especially weird because it says `wantedBy = ["network-online.target"];` but the unit shipped with the package says `After=network-online.target` and `WantedBy=multi-user.target`).
- `chisel-server`
- `snowflake-proxy` - This one's actually probably correct, but I'm unsure enough that it'd be nice for someone who knows it better to confirm.
