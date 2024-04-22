From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages, rocmPackages_5
Date: Mon, 22 Apr 2024 18:41:46 +0000
Message-ID: <305641.c2070604266@nixpkgs.nixlore.dev>
In-Reply-To: <305641@nixpkgs.nixlore.dev>
References: <305641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2070604266
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible fix would be overriding the CMake version that is used inside of ROCm to update to the newer version, and merging that with a PR to master.
The advantage of this compared to https://github.com/NixOS/nixpkgs/pull/305664 would be that we do not need to worry about the fix actually breaking the build once the version update lands (I have not tested that this happens, but I could imagine it does).

It might be a good idea to do this by making the overridden version of `cmake` a part of `rocm-cmake`, and removing extra dependency on `cmake` elsewhere in ROCm.
Also ROCm 5.7 and 6.0 are both broken, so if we want to merge a fix before the CMake version update lands in unstable, we should fix both.

I am not working on a fix for this, and I couldn't merge one, but I'm happy to review PRs.
