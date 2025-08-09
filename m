From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvrescue: init at 24.07
Date: Sat, 09 Aug 2025 06:50:59 +0000
Message-ID: <386357.c3170423631@nixpkgs.nixlore.dev>
In-Reply-To: <386357@nixpkgs.nixlore.dev>
References: <386357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386357#issuecomment-3170423631
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status as of 2025-08-09:

I’ve had significant issues getting FireWire to function correctly on NixOS on my hardware.

I needed [this janky workaround][1] to fix some sort of hotplug issue.

Even with that workaround, `dvrescue` seems unable to transfer from my camcorder, while `dvgrab` functions as expected.

`dvrescue` _can_ successfully drop duplicated frames and merge multiple transfers done with `dvgrab`, however.

This package does seem able to capture when run from an old Linux Mint live USB with Nix installed.

`dvplay` functions as expected on a file with [this patch][2] applied; however, I’m not sure how it’s expected to be used, considering it needs a patch to do what I would otherwise assume is its primary purpose.


[1]: https://discourse.nixos.org/t/hardware-help-getting-firewire-ieee1394-card-working/43262/3
[2]: https://github.com/mipops/dvrescue/pull/975


---

Needing to constantly pull-the-plug reset my main system, have a web of camcorder cables all over my desk, try 6 different kernel versions in an attempt to replicate what works on other distros, etc. is very disruptive to getting anything else done, so I haven’t been able to work on this since the last activity here.

This package builds (for me), and some functionality works (for me), but the main purpose of the program doesn’t (for me), and I don’t know why.

Without figuring out why FireWire is unreliable (for me? everyone?) on NixOS, I can’t really test `dvrescue` fully.

---

> it looks like you're texting the last release verses the latest daily build. You might want to use that as it has the most up-to-date code.

If anyone else is trying to get this working, feel free to test the latest upstream to see if works on NixOS—I’m too busy at the moment to do it myself :(
In the long run, however, I think we should track only the release versions—setting up my MiniDV capture kit to test every new upstream commit sounds like hell, even if it’s working properly.
