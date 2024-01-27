From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Sat, 27 Jan 2024 11:37:44 +0000
Message-ID: <276374.c1913127978@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-1913127978
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beh-10257 Well, that's a different issue than the original issue report. It sounds like the system hibernates fine, and just doesn't resume from the hibernate image.

Did you specify a `resume_offset=` in your `kernelParams`? Currently, both a `resume=` (aka the `boot.resumeDevice` nixos option) and `resume_offset=` parameter are required for hibernation to resume properly from a swap file. The scripted initrd has some fanciness for automatically finding the resume device without a `resume=` parameter, but it doesn't work for swap files. And systemd initrd needs it explicitly configured either way.

In the future, we'll be able to do much better on EFI systems with systemd-initrd. With 254, systemd can store the resume device information in EFI variables so that they're picked up by systemd-initrd automatically, without kernel parameters. When https://github.com/NixOS/nixpkgs/pull/282022 lands, I *believe* it'll work out of the box, in fact. But for now, you do need both parameters specified regardless of scripted vs systemd initrd.
