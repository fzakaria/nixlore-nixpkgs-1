From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.nvidia-container-toolkit: isn't working as expected for Docker GPU passthrough
Date: Mon, 27 Jan 2025 15:23:34 +0000
Message-ID: <377323.c2616057290@nixpkgs.nixlore.dev>
In-Reply-To: <377323@nixpkgs.nixlore.dev>
References: <377323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377323#issuecomment-2616057290
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @yvan-sraka,

Thanks for your report. Given your revision, I think you already have https://github.com/moby/moby/pull/49027/commits/4775621ab6ab5adb94450d8edfa7f85c790070f7 in.

If this is the case, you are hitting another problem that Moby does not read the CDI specs early enough (an incarnation of https://github.com/NixOS/nixpkgs/issues/353059).

I have to check a couple of things and open a PR against Moby to fix this one.

@yvan-sraka can you confirm if you do `systemctl --user restart docker` and then `docker run --device=nvidia.com/gpu=all --rm -it nvidia/cuda:12.6.3-base-ubuntu24.04 bash` again, if it works for you?
