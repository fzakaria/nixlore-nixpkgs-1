From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Thu, 22 May 2025 22:47:39 +0000
Message-ID: <354513.c2902779953@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2902779953
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of investigation, I'd like to suggest to reopen this issue for a few reasons:

1. I agree that adding all libraries installed in the current system is hard to do to avoid conflicts etc… yet one solution is to simply hard-code a large list of good candidates.
2. steam-run was proposed, but it has a few issues: first it is not compatible with Arm, second, according to @ElvishJerricco [it does not add many libraries](https://github.com/NixOS/nixpkgs/blob/e3a39e5b47103de92d13b4f7809294ac730d5e1c/pkgs/by-name/st/steam/package.nix#L36-L852) because steam "uses its own runtime".

So it seems like the best solution would be to add one option in nix-ld to automatically pull a large list of dependencies. The list I gave above might be a good starting point, but we should probably add more.
