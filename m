From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/ungoogled-chromium: audio broken on 135.0.7049.52
Date: Wed, 09 Apr 2025 18:46:26 +0000
Message-ID: <397261.c2790636930@nixpkgs.nixlore.dev>
In-Reply-To: <397261@nixpkgs.nixlore.dev>
References: <397261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397261#issuecomment-2790636930
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, could you post the output of `nix-info --markdown`, that would make reproducing the bug much easier I think.

Are you on nixos? If so, then you are on a version of nixpkgs which isn't even in nixpkgs-unstable or stable yet:

- Your nixpkgs revision corresponds to PR number 396199 (intentionally not pinging as it's irrelevant)
- On the [nixpkgs pr tracker](https://nixpk.gs/pr-tracker.html?pr=396199) this revision isn't in NixOS yet

If you are on NixOS, please downgrade to a channel/flake input which is on one of the release branches (`nixos-24.11`, `nixos-unstable`, etc.).

If you are not on NixOS, it might be a hardware acceleration problem (I don't know what magic youtube is using to play back their videos nowadays but can't hurt to try). Try using [nixGL](https://github.com/nix-community/nixGL).

This might be an upstream issue; there's already a new version merged in nixpkgs: #397185 and #397325 (google-chrome). You could try those.

The revision which updated chromium to `135.0.7049.52` is #395276. Hence @emilylange I guess. But @eclairevoyant could you try finding the last known good version? You could for example run `nix run github:nixos/nixpkgs/62d611a22b0236ff198570e8959a102909321a27#chromium` (that revision is the parent of 395276, see [the history](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/browsers/chromium))
