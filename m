From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 21:25:49 +0000
Message-ID: <393287.c2781099780@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781099780
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  • Updating everything that uses `xen` as a fallback if `xenEfi` 
> doesn't exist (to address the issue mentioned about old generations), 
> so both versions of the bootspec could be supported (very compatible, 
> but not very clear behaviour)
Nope. Too much of a hassle.

>  • Bumping the xen bootspec extension version and publishing two 
> extensions with different schemas, then deprecating the old one (other 
> than being a bit more clear, I don't think this has much benefit over 
> just adding the `xen` field in a recursive set and setting it based on 
> `xenEfi`)
Good idea! I forgot that Bootspec had a version in the extension name.
Bump the current extension to v2 and copy the old extension as v1. Leave 
a comment above the v1 copy saying it'll be deprecated in 25.11, and update
the systemd-boot builder script to use the v2 paths.
