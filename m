From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 14:03:55 +0000
Message-ID: <402787.c2839057600@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#issuecomment-2839057600
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may want to move `webrtc-audio-processing/default.nix` to `pkgs/by-name/we/webrtc-audio-processing/package.nix`, and move `0.3.nix` accordingly. Then, add a new `2.nix` and update the corresponding entries in `pkgs/top-level/all-packages.nix`. #401089 could serve as an example.

OK, I think this is a good way to solve it. I'll try on it.

> **For the merger**: I’m not entirely sure why:
> 
> * `webrtc-audio-processing` (in `0.3.nix`) points to `v0.3.1`,
> * and `webrtc-audio-processing_1` (in `default.nix`) points to `v1.3`.
> 
> Also, since there don’t seem to be any downstream packages. Should we rename them like this?
> 
> * `webrtc-audio-processing` (in `package.nix`), pointing to `v2.1`
> * `webrtc-audio-processing_1` (in `1.nix`), pointing to `v1.3`
> * `webrtc-audio-processing_0_3` (in `0.3.nix`), pointing to `v0.3.1`

I'm also feel puzzled about it. It seems that there is no compatibility between different major versions of `webrtc-audio-processing` . If we change the "default" version to v2.1, then change the input of the packages who have this package as a dependency ( like [this one](https://github.com/NixOS/nixpkgs/blob/43e898e4f37b29896f402e57deee5cab08bd3a97/pkgs/applications/networking/instant-messengers/jami/default.nix#L33)) is needed.
