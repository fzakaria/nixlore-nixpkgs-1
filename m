From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 08:58:26 +0000
Message-ID: <327311.c2228010583@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228010583
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't really know much about Darwin!

Looking online, I can see that `proot` indeed can't be ported to Darwin because that kernel [doesn't provide a way to pause program execution on syscalls](https://github.com/proot-me/proot/issues/81).

`proot` is *roughly* equivalent to `fakeroot` + `fakechroot`. However, though `fakeroot` has been ported to Darwin, `fakechroot` hasn't, and I don't see an equivalent.

One option that would work in theory is to run the `fakeRootCommands` and create the tarball in a VM. But, I don't know if it's even possible to create / run Darwin VMs from Nix, seeing how the kernel is proprietary.

If Docker has a method of running Darwin containers on Darwin without a full VM, maybe that could also be leveraged somehow, but I don't know what that would look like at all.
