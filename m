From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Sat, 26 Jul 2025 10:48:18 +0000
Message-ID: <382355.c3121609934@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3121609934
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and updated this PR.

The software/glasgow/applet/video/rgb_input/test.py test was disabled,
as it broke with https://github.com/NixOS/nixpkgs/pull/397611.

I updated realVersion with the output from `pdm show`, and documented
why pytestCheckHook cannot be used.

Dependencies were slightly reordered, instead of propagatedBuildInputs
we now use dependencies, and build-system is used instead of
nativeBuildInputs to more align with python package style.

I'm not using current HEAD, but a version slightly before that, as `glasgow` prompted me to update the firmware and then got stuck in a `LIBUSB_ERROR_TIMEOUT`, and the version before https://github.com/GlasgowEmbedded/glasgow/pull/958 did work for me.

With this version, I was able to flash a new firmware and use as UART.
