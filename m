From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Thu, 25 Jan 2024 08:13:07 +0000
Message-ID: <282795.c1909617566@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#issuecomment-1909617566
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I grepped through nixpkgs and found all these services that are at least suspicious still since #258680.
> 
>     * `tarsnap-restore-${name}`
Saw this in my previous pass but thought it ok. On second thought I think it should also be After=, I thought that Requires= puts an ordering dependency but I don't think it does.

>     * `errbot`
oops.
> 
>     * `alertmanager-irc-replay`
oops.

>     * `sachet`
>     * `kea-ctrl-agent`
> 
>     * `bitwarden-directory-connector-cli.timer`
> 
>     * `lifecycled-queue-cleaner.timer`
> 
> 
> I also found some other things which aren't related to #258680, but seemed worth noting while I was grepping passed them. All of these pull in `network-online.target` but aren't ordered after it like they almost certainly should be.
> 
>     * `dnscrypt-proxy2`
Hm. It's required for DNS judging by its wantedby of nss-lookup.target but it also probably needs the network. Should it be ordered *after* the network is online?
> 
>     * `pptpd`

Server. May not require it at all, but if it does require it, it should surely be after=. Last actually touched in 2016 besides tree-wide refactors I think. Same author as the next one :D
> 
>     * `xl2tpd`
Suspect this author didn't know how systemd deps worked and nobody noticed it in reviews in 2016. Another vpn server. Honestly maybe we should remove these both entirely? idk. seem either unmaintained or work perfectly?

>     * `zerotierone`
Fancy tailscale-like VPN thingy? I think? I can sorta understand their after=network.target wants=network-online.target, I suppose. Maybe their entire setup is wrong, idk. Not touching it.

>     * `amazon-init`
I can believe this requiring network. Probably authorial intent that is after the network.

>     * `tests/jool.nix`

Finally one sufficiently obvious where we actually can delete the dependency altogether because it is obviously a misuse, for a netcat!

>     * `beam.section.md` - _documents_ pulling in `network-online.target` but not ordering after it.
Changed. Dubious whether it should even pull it in but it is user authored software that we can't assume anything about, maybe it hits an api on startup.
>     * `samba.target`
Found someone wrote a helpful commit message, yay: 50df42f0f314ca423ee299b8dc866fc3b189799b. Appears the intent here is that network actually should be online with the correct IPs.
> 
> 
> And these ones are `wantedBy = ["network-online.target"]`, when they should probably be consumers of `network-online` instead of part of it.
> 
>     * `lifecycled` (especially weird because it says `wantedBy = ["network-online.target"];` but the unit shipped with the package says `After=network-online.target` and `WantedBy=multi-user.target`).
> 
>     * `chisel-server`

briefly reviewed these, I think I agree and I'm changing them.

>     * `snowflake-proxy` - This one's actually probably correct, but I'm unsure enough that it'd be nice for someone who knows it better to confirm.

@yayayayaka
