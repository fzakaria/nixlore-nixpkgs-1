From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Tue, 16 Jul 2024 09:53:53 +0000
Message-ID: <327552.c2230489048@nixpkgs.nixlore.dev>
In-Reply-To: <327552@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#issuecomment-2230489048
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way I'm totally for the spirit of this PR. The least nixos specific
hacks the better. But the hack was added for a reason and I want to make
sure we don't break what the hack originally intended to fix

On Tue, Jul 16, 2024, 11:42 Will Fancher ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/modules/system/boot/stage-2-init.sh
> <https://github.com/NixOS/nixpkgs/pull/327552#discussion_r1679085789>:
>
> > @@ -125,14 +125,6 @@ ln -sfn "$systemConfig" /run/booted-system
>  @shell@ @postBootCommands@
>
>
> -# Ensure systemd doesn't try to populate /etc, by forcing its first-boot
>
> The systemd(1) <https://www.man7.org/linux/man-pages/man1/systemd.1.html>
> manager itself will initialize machine-id(5)
> <https://www.man7.org/linux/man-pages/man5/machine-id.5.html> and preset
> all units, enabling or disabling them according to the systemd.preset(5)
> <https://www.man7.org/linux/man-pages/man5/systemd.preset.5.html>
> settings.
>
> So it sounds like we'll want to make sure there are no unintended side
> effects of unit presets, and that the system manager doesn't get confused /
> make bogus errors because of our readonly /etc/systemd/system directory.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/327552#discussion_r1679085789>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIYM65WPDALFVVQXOHDZMTTJ5AVCNFSM6AAAAABK5YUZRKVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDCNZZG42DCMZTGQ>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
