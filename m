From: "nta" <nta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Sat, 08 Mar 2025 18:33:15 +0000
Message-ID: <376814.c2708435306@nixpkgs.nixlore.dev>
In-Reply-To: <376814@nixpkgs.nixlore.dev>
References: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814#issuecomment-2708435306
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may also have to unpin the asked-for SDL3 version by patching out the version number [here](https://github.com/shadps4-emu/shadPS4/blob/6b3746f3a688cd4c7c2acfbbe8238ebd97235d37/CMakeLists.txt#L160) to just `find_package(SDL3 CONFIG)`. Otherwise, the configure process should just determine our SDL3 as an unsuitable version and ignore it.

It seemed to work without doing so, though at this point both `release-24.11` and `master` seem to have version `3.2.6`, which would imply the dependency check here is a _minimum_ version as current code checks for `3.1.2`. Even though I'm not experienced with CMake, I take it that since SDL3 _does_ include a [version matching file](https://github.com/libsdl-org/SDL/blob/release-3.2.6/Xcode/SDL/pkg-support/share/cmake/SDL3/SDL3ConfigVersion.cmake), and the version constraint doesn't include `EXACT`, this is by design.

> > (and maybe an update to 0.6.0)
> 
> The `unstableGitUpdater` does not care about fixed versions and will just bump past it whenever it can, you may as well just run the updater and let it bump to the latest commit instead.

Right. Yeah, I noticed it's currently _actually_ a pre-0.6.0 release, and running the updater script would match. Similarly, it appears the 'laptop controls' patch can be dropped since shadps4-emu/shadps4@c4bfaa60312c6e224c26eca9a00b7b573253aa42 (and some more recent work) added keyboard remapping support.

I'm currently fixing up the test script to work again after some of the theming changes done by upstream, and will submit the PR right after.
