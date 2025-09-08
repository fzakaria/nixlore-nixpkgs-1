From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: reintroduce nvidia runtime wrappers
Date: Mon, 08 Sep 2025 16:16:23 +0000
Message-ID: <421088.c3267032693@nixpkgs.nixlore.dev>
In-Reply-To: <421088@nixpkgs.nixlore.dev>
References: <421088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421088#issuecomment-3267032693
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gregorburger,

> @ereslibre Sorry for the late response! ... NixCon

Some folks really know how to take good care of themselves! Ha! Hope you enjoyed it! :)

Ah, sorry, alright, I missed the `-v /nix:/nix` bit on your last command! Alright, so:

- `docker run --gpus all --rm ubuntu nvidia-smi`

This is the one that puzzles me based on your config; are you targeting rootful docker?

- `docker run --device=nvidia.com/gpu=all --rm nixos/nix nvidia-smi`

Expected.

- `docker run --device=nvidia.com/gpu=all -v /nix/:/nix --rm ubuntu nvidia-smi`

Already tracked in https://github.com/NixOS/nixpkgs/issues/441227, thanks for opening the issue!
