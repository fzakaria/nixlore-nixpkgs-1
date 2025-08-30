From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 30 Aug 2025 06:47:45 +0000
Message-ID: <393287.c3239007306@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3239007306
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the issue I noticed, and it was related to building multiple generations with Xen enabled and disabled. The Limine builder script is very proactive about cleaning up after itself, and so is the Xen code, so I've added a few more safety checks to remove some assumptions being made in the script. There were a couple of places where operations are being performed on files where the directory may have been cleaned up in a previous application, by Xen garbage collection or by the general Limine garbage collection, so now the script ensures the files exist before trying to operate on them. I tested enabling and disabling Xen with Limine a few times back and forth and was not able to reproduce the issue with these fixes in place, and was able to boot the generated Xen generations without issue. From my perspective the issues I know about are all resolved & everything is rebased and ready for further review & merging now.
