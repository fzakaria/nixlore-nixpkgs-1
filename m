From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Sat, 08 Mar 2025 16:19:00 +0000
Message-ID: <376814.c2708376824@nixpkgs.nixlore.dev>
In-Reply-To: <376814@nixpkgs.nixlore.dev>
References: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814#issuecomment-2708376824
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding sdl3 to `buildInputs`

You may also have to unpin the asked-for SDL3 version by patching out the version number [here](https://github.com/shadps4-emu/shadPS4/blob/6b3746f3a688cd4c7c2acfbbe8238ebd97235d37/CMakeLists.txt#L160) to just `find_package(SDL3 CONFIG)`. Otherwise, the configure process should just determine our SDL3 as an unsuitable version and ignore it.

> (and maybe an update to 0.6.0)

The `unstableGitUpdater` does not care about fixed versions and will just bump past it whenever it can, you may as well just run the updater and let it bump to the latest commit instead.

Aside from that, :+1:.
