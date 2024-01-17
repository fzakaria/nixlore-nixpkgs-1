From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] opencv4: support 10 <= cuda < 12
Date: Wed, 17 Jan 2024 21:09:44 +0000
Message-ID: <281616.rc1456488571@nixpkgs.nixlore.dev>
In-Reply-To: <281616.patch.27a6e79a712d@nixpkgs.nixlore.dev>
References: <281616@nixpkgs.nixlore.dev> <281616.patch.27a6e79a712d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281616#discussion_r1456488571
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix

Oh, this is news to me. Is `nix build -f . --argstr system aarch64-linux --arg config '{ cudaCapabilities = [ "6.2" ]; cudaEnableForwardCompat = false; cudaSupport = true; allowUnfree = true; }' -L opencv4` broken? I just tried and I saw there's compat driver for `6.2`, but we could disable it
