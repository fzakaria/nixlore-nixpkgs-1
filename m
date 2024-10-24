From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: init at 8.2.6
Date: Thu, 24 Oct 2024 16:08:57 +0000
Message-ID: <348351.c2435701290@nixpkgs.nixlore.dev>
In-Reply-To: <348351@nixpkgs.nixlore.dev>
References: <348351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348351#issuecomment-2435701290
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package builds and runs correctly on `aarch64-darwin` (but I only tested the basic startup of the binary, I didn't test the functionality), so it may be worth expanding the list of supported systems in the package.

Thanks for testing & reviewing!

~~Kinda makes sense, since it doesn't do/need anything platform specific, really. I can test it myself a bit more under x86_64-darwin, sounds like a good idea.~~

Edit: Looking again at the source, 3 of the 5 subcommands require access to Linux's sysfs in some form and/or call `udevadm` - these commands are though not meant to be run on a "end-user system" like Darwin, but rather the target for which the ISO should be prepared.

So not really sure if it's sensible to include Darwin as a target.
