From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: emulatedPkgs
Date: Mon, 25 Mar 2024 03:43:23 +0000
Message-ID: <296787.c2017155080@nixpkgs.nixlore.dev>
In-Reply-To: <296787@nixpkgs.nixlore.dev>
References: <296787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296787#issuecomment-2017155080
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently trying to figure out a way to test for `binfmt_misc` namespace capability in the kernel that isn't just attempting to register an interpreter directly, in case someone who disabled/relaxed the sandbox attempts to build one of these derivations. In those cases if the user also somehow ends up with root (not sure whether this is likely/possible), the build could potentially "succeed" but silently alter global `binfmt` settings, which would be fairly problematic. In the worst case it's possible to make a system unbootable this way (by attempting to register an interpreter for the native platform). The last scenario requires that a user alters precisely the right settings in precisely the wrong ways, but it *is* still *possible*. If anyone has any ideas do feel free to let me know.
