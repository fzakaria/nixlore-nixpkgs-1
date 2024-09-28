From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Sat, 28 Sep 2024 00:27:45 +0000
Message-ID: <344920.c2380315041@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2380315041
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not essential, but I've been hoping to get systemd initrd enabled by default for this release. Here's the blockers for that:

- https://github.com/NixOS/nixpkgs/issues/309190 It's still not known *why* this happens, but a fix is known. We need to put GDM on tty1, which requires `switch-to-configuration` changes to avoid its `Conflicts=getty@tty1.service` directive killing the desktop.
- https://github.com/NixOS/nixpkgs/issues/317901 I don't care too much about this, because bcachefs is experimental after all. But I do have a solution for it: https://github.com/ElvishJerricco/bcachefs-fstab-generator
- https://github.com/NixOS/nixpkgs/issues/250003 This is a slightly breaking change. The planned solution is to set the device timeout to infinite. This has not been done yet.
- We need to detect incompatible options and fallback to scripted initrd when they're used. This also has not been done yet, but it should be relatively easy. There aren't very many incompatible options.

Other than that, I think it's good to go. Please let me know if you have any other problems with it. I intend to fix the above issues in the next week or two.

We can delay this till after 24.11, which would make things easier. But that would be very disappointing IMO.
