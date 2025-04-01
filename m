From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: should have option to not write a random seed to the ESP
Date: Tue, 01 Apr 2025 19:40:33 +0000
Message-ID: <394739.c2770507737@nixpkgs.nixlore.dev>
In-Reply-To: <394739@nixpkgs.nixlore.dev>
References: <394739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394739#issuecomment-2770507737
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that it would be difficult for anyone who can only _read_ the persistent random seed from `/boot`, while NixOS is running, to do much of anything with it.

However, an adversary with physical access to the computer (note that in a dual-boot configuration this includes malware running in the other OS) can _replace_ any persistent random seed in the ESP, no matter what security controls are placed on it while NixOS is running.  This is _easier_ for anything in the ESP than on any other partition, as it must be unencrypted and formatted as VFAT.  If you don't see why it's a serious security risk for an adversary to be able to replace a random seed used early in boot, even when that seed goes through cryptographic "whitening" before use, please read <https://blog.cr.yp.to/20140205-entropy.html>.  __This__ is why random seeds in `/boot` should be off by default.

Finally, I assert that `/boot` _should_ in most installations be world-readable, because of the troubleshooting tools I mentioned.
