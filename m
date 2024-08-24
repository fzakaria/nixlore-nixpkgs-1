From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreWolf is missing some settings
Date: Sat, 24 Aug 2024 18:41:17 +0000
Message-ID: <300107.c2308490909@nixpkgs.nixlore.dev>
In-Reply-To: <300107@nixpkgs.nixlore.dev>
References: <300107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300107#issuecomment-2308490909
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from a cursory parusal of the librewolf nix files, this is -NOT- librewolf. Its basically a hacked together variant of mozilla firefox. i.e., its not actually constructed from a core librewolf build... its not even mentioned on the librewolf.net page as a supported version...
> 
> If you want Librewolf on nix, use the flatpak. This needs to be built from the ground up as librewolf to be sure it meets the intent.

Librewolf is a variant of Firefox. It's Firefox, plus some build options, plus some patches. The Nix build reuses the upstream patch set and build options.

The Nix package is a reproducible, from-source build of Librewolf. It is maintained by nixpkgs maintainers, not the upstream project.

Certain aspects of the Librewolf build script make it unusable in a Nix context. For example, it fetches things from the network without checking hashes. So that part is not re-used in the Nix package.

For those that prefer using upstream binaries, I'm not opposed to having a librewolf-bin package in nixpkgs.
