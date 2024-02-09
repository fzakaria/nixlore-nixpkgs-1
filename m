From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Fri, 09 Feb 2024 15:00:07 +0000
Message-ID: <285118.c1936084360@nixpkgs.nixlore.dev>
In-Reply-To: <285118@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#issuecomment-1936084360
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [ofborg logs](https://logs.ofborg.org/?key=nixos/nixpkgs.285118&attempt_id=2c6a15b7-3a3b-4ca3-a0bf-62490cc5b1c6), `netsurf.libparserutils` might need `libiconv` as a dependency on x86_64-darwin.

You can test with, if Rosetta is enabled,
- `nix-build -A netsurf.libparserutils --argstr system x86_64-darwin`, or,
- `nix build .#netsurf.libparserutils --system x86_64-darwin`.
