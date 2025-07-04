From: "PedrobyJoao" <PedrobyJoao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nix-gc: No validation for nix.gc.options leads to silent runtime failures
Date: Fri, 04 Jul 2025 22:16:43 +0000
Message-ID: <422538.c3037313523@nixpkgs.nixlore.dev>
In-Reply-To: <422538@nixpkgs.nixlore.dev>
References: <422538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422538#issuecomment-3037313523
X-GitHub-Login: PedrobyJoao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first thought. my thinking was to open a PR validating the options based on a hardcoded enum of valid flags.

Though, that does not seem reliable. A `Nix` update to the command's flags might mess things if `nixpkgs` is not updated together with its `Nix` version.

Another possible solution that one might think of is: `nix-*` cmds shall implement a `nix-* --flags` which simply outputs all valid flags for the cmd. And then we get the output for it when evaluating the pkg for Nix itself (on postInstall), saving to a file as json, and then here on `nix-gc.nix` we would validate based on that. That way, we wouldn't have compatibility problems with Nix versions.

but I don't know this code well, so there might be other better options
