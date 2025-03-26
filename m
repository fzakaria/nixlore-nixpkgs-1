From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 26 Mar 2025 00:29:53 +0000
Message-ID: <359680.c2752831334@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2752831334
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking with someone on the official ALVR discord, this is most likely an issue with nixpkgs alvr derivation not using some patches on alvr's dependencies.

The ALVR nix derivation misses the `prepare-deps` step from the [Building from Source](https://github.com/alvr-org/ALVR/blob/nix-nvidia/wiki/Building-From-Source.md) guide, which builds custom ffmpeg, x264 and **nvenc-headers**. 
ALVR supposedly also switched recently from flatpak to statically compiled, so this could explain the nix breakage.

We'll try to see if the xtask steps can be replicated in Nix. We don't like the idea of trying to recreate a part of their build system, but we don't think having a custom ffmpeg etc. in the same derivation would be nixpkgs compliant? Maybe correct is the better term.(Could they be worst case placed under a sub attribute in out, similar to dev?)

The [nix-nvidia](https://github.com/alvr-org/ALVR/tree/nix-nvidia) branch in ALVR may be useful for debugging, as it provides a shell.nix file.
