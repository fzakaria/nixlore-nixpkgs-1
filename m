From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 20:32:26 +0000
Message-ID: <393287.c2755683689@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2755683689
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For some odd reason, I noticed that the first entry in the cmdline and module_string seems to be ignored when using the multiboot module. I've worked around this in the script, but also want to investigate if this is a bug in the script or the limine host binary. It seems from the logs it is being correctly passed, but when booting the first argument seems to be ignored or not received by the relevant multiboot kernel or Linux kernel (which is loaded as the second module, the Xen kernel being the first). I've worked around this by adding a -- as the first argument, as this is a no-op and everything works correctly with this in place.
> 
> The `limine` host tool does not parse config files, so it can't be an issue there. It could be a Limine (bootloader) bug or a Xen kernel bug. Or maybe it's intended for whatever reason, I don't really know much about Xen. Will look into this soon, and will review in a few hours hopefully.

Thanks, that would be awesome. And just to clarify (I compressed some detail), this happens when the multiboot module is used, and impacts both the Linux kernel commandline and Xen kernel. In the logs however it does seem like the bootloader is parsing the file correctly and passing all the values along, they just don't seem to make it to the module with all options intact.
