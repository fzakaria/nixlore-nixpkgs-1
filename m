From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTabletDriver user service is missing
Date: Sun, 09 Feb 2025 13:17:34 +0000
Message-ID: <318274.c2646299635@nixpkgs.nixlore.dev>
In-Reply-To: <318274@nixpkgs.nixlore.dev>
References: <318274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318274#issuecomment-2646299635
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally fixed it!

`systemctl list-units --user --all` would show `opentabletdriver.service` but trying `systemctl status --user opentabletdriver.service` would return nothing.

In some logs somewhere (I don't remember where) I found it was trying to load `~/.config/systemd/user/opentabletdriver.service` which was a symlink that went nowhere (it was linking to some old nix derivation that was no longer present - judging by the path)

Thanks to @ilsubyeega as I wouldn't have checked if the link was valid or not.

Removing the offending symlink, rebuilding and restarting fixed the issue.
