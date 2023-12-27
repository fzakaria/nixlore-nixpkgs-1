From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libao: fix build
Date: Wed, 27 Dec 2023 21:05:49 +0000
Message-ID: <275676.c1870626546@nixpkgs.nixlore.dev>
In-Reply-To: <275676@nixpkgs.nixlore.dev>
References: <275676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275676#issuecomment-1870626546
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval when `config.pulseaudio` is set, you probably forgot parentheses:
```
nix-repl> {}.pulseaudio or lib.meta.availableOn stdenv.hostPlatform libpulseaudio
true

nix-repl> { pulseaudio = true; }.pulseaudio or lib.meta.availableOn stdenv.hostPlatform libpulseaudio
error: attempt to call something which is not a function but a Boolean

       at «string»:1:1:

            1| { pulseaudio = true; }.pulseaudio or lib.meta.availableOn stdenv.hostPlatform libpulseaudio
             | ^
```
