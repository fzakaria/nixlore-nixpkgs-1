From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add airgap images to passthru attributes
Date: Tue, 30 Jul 2024 11:38:41 +0000
Message-ID: <330838.c2258143110@nixpkgs.nixlore.dev>
In-Reply-To: <330838@nixpkgs.nixlore.dev>
References: <330838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330838#issuecomment-2258143110
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a few changes:

- The update script prefetches all zstd airgap images archives that are associated with the release, if more archives are added, they will be added as passthru attributes automatically
- The builder assigns the `airgapImages` passthru based on the hostPlatform/system, though, this only works for `aarch64` and `x86_64`
- There is additionally an `imageList` passthru that lists all images contained in the airgap archives. This could be useful for SBOMs and similar but also helps with testing
-  There is a NixOS test that checks the import of airgap images
- I changed the "versions" file to be a json as this is much easier to create in the update script and spares me from whitespace formatter errors

This started as a simple idea which I thought was easy to implement but escalated quickly. The current implementation assumes very little of how k3s release artifacts are organized and should be able to adapt automatically to changes in the upstream release process. However, it still uses are more or less hard-coded mapping of architecture strings (e.g. `aarch64` <-> `arm64`).

After all I still think this is very useful, but maybe I'm too influenced by my k3s use case...let me know if you have concerns.
