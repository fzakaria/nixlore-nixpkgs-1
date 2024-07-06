From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2_ttf failing to compile C
Date: Sat, 06 Jul 2024 04:27:03 +0000
Message-ID: <296692.c2211629646@nixpkgs.nixlore.dev>
In-Reply-To: <296692@nixpkgs.nixlore.dev>
References: <296692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296692#issuecomment-2211629646
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn’t an issue with SDL2_ttf in nixpkgs. The project you’re trying to build isn’t using `pkg-config` to locate the SDL2_ttf headers. If it did, the path to SDL2 would also be added automatically.

You can fix this by setting `env.NIX_CFLAGS_COMPILE` in your derivation to `-I${lib.getDev SDL2}/include/SDL2`. You also add pkg-config as a `nativeBuildInput` then either patch the `Makefile` to invoke `pkg-config --cflags SDL2_ttf` or update `NIX_CFLAGS_COMPILE` with its output in `preBuild` in your derivation.
