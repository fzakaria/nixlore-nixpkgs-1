From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 19:07:58 +0000
Message-ID: <328247.c2412025100@nixpkgs.nixlore.dev>
In-Reply-To: <328247@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2412025100
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off-topic: this time iterating on this I used the following snippet in an attempt to 1) control the # of rebuilds, 2) speed up the iterations with ccache: https://gist.github.com/SomeoneSerge/82460e72478c295023fb9c6c11f39c8a. On the former item this file, placed in the nixpkgs root, instantiates a small selection of the current checkout's packages in an overlay applied to an older nixpkgs revision (`<nixpkgs>`). This didn't actually make any difference for present PR, but I already had this bit handy from elsewhere and kept it. As for ccache, I hadn't used it with Nixpkgs before, and this was my first trial. Rather than using `extra-sandbox-paths` directly, I  marked the ccached derivations with `requiredSystemFeatures = [ "ccache" ]` and relaxed the sandbox using `programs.nix-required-mounts`. I also used an adapted stdenv to for extending the `requriedSystemFeatures` because a bunch of packages seem to inherit toolchains via passthru attributes or such.
