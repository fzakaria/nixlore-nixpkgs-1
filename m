From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: remove
Date: Wed, 20 Mar 2024 14:29:12 +0000
Message-ID: <295853.c2009709710@nixpkgs.nixlore.dev>
In-Reply-To: <295853@nixpkgs.nixlore.dev>
References: <295853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295853#issuecomment-2009709710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 1.19 pre-releases use Electron 25 (EOL in Nixpkgs) and are subject to balena-io/etcher#4150, making the bump failing for users on every other Linux distro (which is why Etcher is at 1.18.14 on Repology, and even that [doesn't work](https://aur.archlinux.org/packages/balena-etcher#comment-949686)). My previous attempt can be found at #261626.

From my experience, building from source offline isn't possible since 1.18.12, due to the transition from `package-lock.json` to the incomplete `npm-shrinkwrap.json`, and even for 1.18.11, the source-built Etcher failed to flash any drives for obscure reasons.

I've also tried using the appimage, which succeeded at every step before flashing, which failed due to an unresolved issue: #205082. I think that's the only direction to go, if anyone wants to play around.

So as the maintainer of `etcher`, I basically found no way to bump this package but keep it at version 1.18.12. I'd suggest existing users (are there really any?) switch to better alternatives, such as `rpi-imager`.
