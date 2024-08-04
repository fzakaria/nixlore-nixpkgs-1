From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: propagate the apple sdk
Date: Sun, 04 Aug 2024 03:00:46 +0000
Message-ID: <332146.c2267268916@nixpkgs.nixlore.dev>
In-Reply-To: <332146@nixpkgs.nixlore.dev>
References: <332146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332146#issuecomment-2267268916
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some detail and background: `overrideSDK` was added at literally the last minute to 23.11. I had to add it during the final staging-next cycle to fix curl because otherwise it was going to break things propagating frameworks. That version was incomplete. I improved it for 24.05, but I realized during that work it would not be possible to implement it generally. In particular, anything that is a dependency but not an input is invisible to it (e.g., in a hook or a file or a string).

The Darwin refactor will turn the SDK into a normal package. If you need the 11.x SDK, you add `apple-sdk_11` as a build input. If your package exposes the SDK as part of its public API, you can propagate it. This will all work as expected for a normal package. If you need to set the deployment target, you will be able to use `darwinDeploymentTargetHook` to do that.

Another aspect of this is I am reworking how SDKs are built. I have the 10.12 through 14.4 SDKs in my WIP branch. They all build, and they all have source-based components. There’s not going to be a difference in SDKs between Darwin platforms other than what’s available. `xcrun` will also be available in the stdenv, pointing the nixpkg SDK and binaries.

I have a very WIP branch available at https://github.com/reckenrode/nixpkgs/tree/darwin-sdk-refactor. It’s very messy (because I’m using an adapter right now to avoid stdenv bootstraps), but the core of it works. I have successfully built Wine, MoltenVK, RPM, xcbuild, and btop with appropriate SDKs. It’s very unlikely this will land for the next staging-next cycle (because I still have to sort out bootstrapping the stdenv), but it may the one after that, and it will definitely be in 24.11.
