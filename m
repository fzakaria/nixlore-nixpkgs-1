From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: don't propagate bin output
Date: Sun, 21 Jul 2024 08:40:05 +0000
Message-ID: <328804.rc1685684501@nixpkgs.nixlore.dev>
In-Reply-To: <328804.patch.3f15de595911@nixpkgs.nixlore.dev>
References: <328804@nixpkgs.nixlore.dev> <328804.patch.3f15de595911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328804#discussion_r1685684501
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix

On a more general note:

- This should maybe exclude "binaries": https://github.com/NixOS/nixpkgs/blob/db5bef926bd6bcb8ff305bf3a7602fda95e2de7a/pkgs/build-support/setup-hooks/multiple-outputs.sh#L195-L197
- It's often awkward we cannot get headers (which we put into `.dev`) separately from `propagatedBuildOutputs`. In this case it was an issue for cross-compilation. Another instance where I encountered this is when I wanted to build `scipy` against `numpy_2` and propagate `numpy` (<2) for wider compatibility
