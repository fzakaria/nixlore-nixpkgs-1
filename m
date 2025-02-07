From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] Dolphin-mounted remote filesystems not accessible from many applications
Date: Fri, 07 Feb 2025 05:18:51 +0000
Message-ID: <379307.c2641969465@nixpkgs.nixlore.dev>
In-Reply-To: <379307@nixpkgs.nixlore.dev>
References: <379307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379307#issuecomment-2641969465
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is two packages for this it seems, the first is [`kdePackages.kio-fuse`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/misc/kio-fuse/default.nix) and the second is [`kio-fuse`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/kio-fuse/default.nix)

[From what I can tell, `kdePackages.kio-fuse` is already imported when you enable plasma. ](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktop-managers/plasma6.nix#L100)

I cannot really tell what the actual differences between these packages are, but they override eachother (sorry I don't understand how this element of nix works) so only one will ever end up on the final output. It seems that `kdePackages.kio-fuse` contains a 'nix-support' directory?

I can however replicate this issue on my computer (usecase: play video with mpv over ssh mounted via dolphin)

1. By default enabling plasma works, as it brings in `kdePackages.kio-fuse`.
2. Adding `kio-fuse` and rebooting does not work.
3. Removing `kio-fuse` and rebooting fixes it again.

I think then that you had `kio-fuse` being imported and overwriting the good package perhaps?

I am not sure what the purpose of the `kio-fuse` package is, but if it is a duplicate, it should be removed to prevent this issue from occurring.

@joepie91 could you try replicating this on your machine?
