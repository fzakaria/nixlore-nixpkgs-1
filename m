From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 10 Jul 2024 10:43:24 +0000
Message-ID: <308283.c2220169603@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2220169603
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, I'd like to see a generic solution that prevents any kind of accidental execution of target binaries in a cross build, to avoid reproducibility problems from binfmt_misc. But I can only think of ptrace hacks (or patching bash, if we only want to catch this being done from nix build scripts. Or VMs.), not ideal.

Yes that would be nice to have. I was very surprised that some cross builds were working while I expected them to fail, only to remember that I have `binfmt.emulatedSystems = [ "aarch64-linux" ];` set on my build machine. I don't know about checking it on the shell script side, but I find it curious that this kind of system config leaks into the build at all.
