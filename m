From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sm64ex: Executable not added into PATH.
Date: Mon, 07 Jul 2025 04:36:38 +0000
Message-ID: <422727.c3043449801@nixpkgs.nixlore.dev>
In-Reply-To: <422727@nixpkgs.nixlore.dev>
References: <422727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422727#issuecomment-3043449801
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.sm64ex.*` is not a NixOS module. This is not our bug.

The `$PATH` issue is most likely a misconfiguration on your system or a `home-manager` bug. Adding the package to `environment.systemPackages` in a NixOS system, or using `nix-shell` will work, as the binary is installed to `$out/bin`.

It also seems that `nixpkgs` is not in your `$NIX_SEARCH_PATH`. This is not ideal, and you should correct it as soon as you are able.
