From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glamoroustoolkit: binaries do not work OOTB exact program not version locked (will DL lastest)
Date: Thu, 30 May 2024 23:28:05 +0000
Message-ID: <316017.c2140998787@nixpkgs.nixlore.dev>
In-Reply-To: <316017@nixpkgs.nixlore.dev>
References: <316017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316017#issuecomment-2140998787
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into the package there is a script called `GlamorousToolkit-GetImage` with comment saying it should be run in an empty folder, so it can download the latest version of the [`gtoolkit`]() repo. Then re-running `GlamorousToolkit` in that folder will work and open the app..

So basically what is in nixpkgs is a launcher, and there is zero version lock on the version of the toolkit (unlike all other Nix packages 👀).

In review of the original PR adding this pkg (#235084) there is the mention that the VM (what is in nixpkgs) isn't updated often, but the toolkit itself is updated multiple times a day.
👉 Do they not have some kind of periodic stable releases?

To match the rest of Nixpkgs, the `glamoroustoolkit` package should really package a single version, not only the VM and a script to get the latest version..
And if the real issue for Nix packages is that it's updated too often, maybe block automatic update via bot or schedule updates less often? 🤔

Also I think the current `glamoroustoolkit` package should be renamed `glamoroustoolkit-vm` (or `gtoolkit-vm`) then we can make a new package `glamoroustoolkit` (or `gtoolkit`?) for the app itself 🤔

cc @AndersonTorres as you reviewed & merged the original PR

---
This could potentially allow in the future the ability to package with Nix whole custom tools built using GT, use them with confidence in CI, ...
