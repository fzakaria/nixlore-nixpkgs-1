From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 28 Jun 2025 22:33:19 +0000
Message-ID: <393287.c3016103827@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3016103827
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dug out my two-decades-old BIOS-only laptop for testing this PR in the past week. The last rebase commit ([f1b56cd](https://github.com/NixOS/nixpkgs/commit/f1b56cd534efcc7067a43f826bdcb37bf062f875)) failed to boot while the previous one ([1d58c4e](https://github.com/NixOS/nixpkgs/commit/1d58c4e4e784d5796954d1604cee777e76c2f9bd)) did build and boot successfully.
>
> ```
> ** xen-dom0
> Traceback (most recent call last):
>   File "/nix/store/lhqcb9zrqvksbknxmz7wb07w8nmsv7ph-limine-install.py", line 630, in <module>
>     main()
>     ~~~~^^
>   File "/nix/store/lhqcb9zrqvksbknxmz7wb07w8nmsv7ph-limine-install.py", line 619, in main
>     install_bootloader()
>     ~~~~~~~~~~~~~~~~~~^^
>   File "/nix/store/lhqcb9zrqvksbknxmz7wb07w8nmsv7ph-limine-install.py", line 398, in install_bootloader
>     limine_xen_dir = os.path.join(limine_dir, 'xen')
>                                   ^^^^^^^^^^
> NameError: name 'limine_dir' is not defined
> Failed to install bootloader
> Error while activating new configuration.
> ```
Thank you for testing this out @hehongbo! It looks like I missed a variable rename from `limine_dir` to `limine_install_dir` in the recent rebase. I've fixed that on my branch now. Now that I've got the hardware in my workshop, I'll be testing this again myself, but if you could also test it when you get a chance, that would be really helpful.
