From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 19:21:32 +0000
Message-ID: <328713.rc1685798170@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685795228@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685795228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685798170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix

Okay, that leaves me with

implicit, via DevicePolicy=closed
- [x] /dev/null
- [x] /dev/random

explicit, via DeviceAllow=
- [x] /dev/kfd
- [x] /dev/dri/renderD128
- [x] /dev/dri/card128 (ENOENT, why not card1?)
