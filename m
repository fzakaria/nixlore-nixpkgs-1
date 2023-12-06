From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Wed, 06 Dec 2023 16:28:14 +0000
Message-ID: <272393.c1843243160@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1843243160
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pjones you generally shouldn't change stateVersion when upgrading NixOS: https://wiki.nixos.org/wiki/FAQ/When_do_I_update_stateVersion

That said, this looks like it's not due to the stateVersion change, given that you explicitly enabled swraid... Maybe you could poke around in the initramfs by adding `boot.shell_on_fail` to your kernel command line, and see if you can get the RAID online from there?
