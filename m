From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 27 Nov 2024 21:52:02 +0000
Message-ID: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After connecting the headset to ALVR and launching SteamVR the view in the headset goes completely black. The VR view on the laptop screen shows SteamVR and the image moves correctly with the movement of the headset and controllers.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have Quest 2 (larger storage version) with ALVR app 20.11.1 (latest right now) installed
2. Have my system: https://codeberg.org/balint/nixos-configs#tuxedo
3. Open ALVR dashboard
4. Connect headset
5. Start SteamVR from ALVR
6. Enable SteamVR VR view to observe the corrrect image being generated
7. Look in the headset to see black

## Expected behavior

VR views should show on the headset

## Additional context

I tried adding ~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command% to SteamVR's launch settings as suggested in [this comment](https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2211817879) but then SteamVR just ends up crashing every time the headset connects. I tried a couple of different settings in ALVR for resolution, refresh rate, encoding, sound, etc, but didn't try everything.

I realised that the ALVR version on my device is 20.11.1 but the one in nixpkgs unstable is 20.11.0 so I forked nixpkgs and bumped the version but the result was the exact same after adding my fork to my system flake and rebuild-switching.

My computer is a Tuxedo Pulse 14 Gen 4 laptop: AMD Ryzen 7 8845HS, no dedicated GPU, no nvidia
My nixpkgs is nixos-24.11 with some packages - like ALVR - pulled from nixos-unstable. Steam should come from 24.11 so it should not have the issue the one on unstable has, unless I misunderstood what is in 24.11 now.

I haven't used ALVR on NixOS before so I don't have a version that worked that I could bisect between.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.9-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20241123.0c58267`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/fnbr9s78sy4islw83vsaf0hgf88hih5v-source`

## Notify maintainers

Tagging people participating in the [source build PR](https://github.com/NixOS/nixpkgs/pull/308097) or having similar issues
@jopejoe1 
@NovaViper 
@eyJhb 
@DaRacci 
@LuNeder 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359680
