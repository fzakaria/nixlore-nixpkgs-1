From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis-bin: 5.0.5 -> 6.1.0
Date: Mon, 24 Jun 2024 08:49:16 +0000
Message-ID: <303364.c2185953524@nixpkgs.nixlore.dev>
In-Reply-To: <303364@nixpkgs.nixlore.dev>
References: <303364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303364#issuecomment-2185953524
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhankas @danth please see below for a question for ya'll

I've prepared a commit (https://github.com/Ramblurr/nixpkgs/commit/72d34ee020fd4460dc3fd9e62577a386583f5f7e) that we can PR that will:

* Bump ocis-bin to 6.0.0
* Adds an update script that can be used by the `passthru.updateScript` [0]
* Adds the full range of architectures released by owncloud
    * darwin: amd64, aarch64
    * linux: i686, x86_64, arm, aarch64

[0]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

However I haven't opened the PR yet because I want to discuss with you all whether we should target the rolling release or the production/stable release?

Owncloud documents the release types here: https://owncloud.dev/ocis/release_roadmap/#release-types

Currently with 5.0.5 we are on the Production (aka stable) release channel, if we go to 6.0.0 we will be moving to the Rolling release channel.

As you can see in the table on the page I linked, the next Production release won't happen until 11.11.2024

**Any thoughts on this?**

my thoughts:

* I don't mind using a rolling release on my nixos unstable systems, however for my nixos stable systems I would prefer to use a Production release.
* It's not clear to me whether we can get the 11.11.2024 oCIS Production release into the NixOS 24.11.
    *  maybe we can backport it?
