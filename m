From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire tests failing due to lack of ALSA plugin configuration
Date: Mon, 18 Nov 2024 16:10:59 +0000
Message-ID: <357004.c2483489653@nixpkgs.nixlore.dev>
In-Reply-To: <357004@nixpkgs.nixlore.dev>
References: <357004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357004#issuecomment-2483489653
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Known issue

Ah, sorry if I just opened a duplicate, I just haven't found any info on that (may not have used the right keywords).

> we currently don't have a good way to skip it

Wouldn't it be pretty easy (and not too hacky IMHO) to `rm` the offending test in `preInstallPhase` or something?

Alternatively, [providing the *testConfig* parameter](https://github.com/NixOS/nixpkgs/blob/5e4fbfb6b3de1aa2872b76d49fafc942626e2add/nixos/tests/installed-tests/default.nix#L21) in the [test definition](https://github.com/NixOS/nixpkgs/blob/5e4fbfb6b3de1aa2872b76d49fafc942626e2add/nixos/tests/installed-tests/pipewire.nix#L3-L5) to set `services.pipewire.alsa.enable = true` might work (currently testing that).
