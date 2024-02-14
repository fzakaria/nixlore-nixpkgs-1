From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] Support systemd-boot files on encrypted partition
Date: Wed, 14 Feb 2024 02:01:24 +0000
Message-ID: <277764.c1942973881@nixpkgs.nixlore.dev>
In-Reply-To: <277764@nixpkgs.nixlore.dev>
References: <277764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277764#issuecomment-1942973881
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to use netboot-minimal as a UKI to generate a usable nixos image that fits in a single file on the EFI system partition. From there, you can use pretty much whatever method you want to decrypt and mount your main partition and then kexec into a generation and profile of choice that's on that partition.

I'm currently experimenting with something like this and it's been pretty promising. It may even be possible to skip systemd-boot altogether and boot directly into the intermediate image and autorun some kind of boot menu. (Since it'd be a nixos image, the menu wouldn't even need to worry about mounting, since you can just specify that in the config like any other NixOS installation.)
