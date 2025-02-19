From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_signal-desktop(aarch64-linux)_7.36.0_?= =?utf-8?q?=E2=86=92_7.42.0?=
Date: Wed, 19 Feb 2025 02:25:41 +0000
Message-ID: <382881.c2667358903@nixpkgs.nixlore.dev>
In-Reply-To: <382881@nixpkgs.nixlore.dev>
References: <382881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382881#issuecomment-2667358903
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's aarch64 builds for Fedora that are up-to-date, which is what I was using previously: [copr.fedorainfracloud.org/coprs/useidel/signal-desktop/build/8650608](https://copr.fedorainfracloud.org/coprs/useidel/signal-desktop/build/8650608/) It's the wrong platform though so I don't know if this is useful at all.

I just modified the Signal Desktop derivation very slightly to unpack the RPM and account for the different directory structure and the entire derivation can build as usual and produce a working patched binary.

I bundled it up nicely in a flake: https://github.com/youwen5/signal-desktop-flake. However there is some discrepancy between the file structure of an unpacked `.deb` and `.rpm` which required me to make a ton of small file path adjustments in the derivation. I am not sure exactly how the maintainers would want to upstream this but the easiest way I see is to just move some files around in `postFetch` to replicate the extracted deb directory structure so we can keep sharing one derivation.

If we can't get it building from source, it seems much better to rely on this COPR used by thousands of Fedora users rather than a niche Mobian repo which is regularly out of date as @emilazy mentioned.

Also, for anyone running Asahi Linux, there is an issue https://github.com/signalapp/Signal-Desktop/issues/7166 with electron that causes crashes on systems with 16k page sizes. Once you update from `7.36.0` to `7.42.0` you will crash regularly (I also observed this behavior with other electron apps like Vesktop). I added an option to my flake, `electronPageSizeFix`, that injects a flag to the wrapper which temporarily fixes this while the patched electron makes its way to Signal upstream.
