From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --fast is not equivalent to --no-build-nix (as the docs state)
Date: Mon, 24 Feb 2025 08:42:33 +0000
Message-ID: <384685.c2677746188@nixpkgs.nixlore.dev>
In-Reply-To: <384685@nixpkgs.nixlore.dev>
References: <384685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384685#issuecomment-2677746188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nixos-rebuild-ng`, `--fast` is equivalent to `--no-reexec` and `--no-build-nix` doesn't exist since the concept of building Nix doesn't exist. Instead the derivation of `nixos-rebuild-ng` includes Nix in PATH in the wrapper script, and during a reexec we will end up using a new Nix.
