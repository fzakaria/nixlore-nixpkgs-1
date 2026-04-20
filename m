From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Mon, 20 Apr 2026 17:49:41 +0000
Message-ID: <419593.rc3112614725@nixpkgs.nixlore.dev>
In-Reply-To: <419593.patch.8a6898ffcf4c@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.patch.8a6898ffcf4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r3112614725
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

For the "move to by-name" part of this PR, we could create a reference under `pkgs/by-name` with the [`python3Packages.toPythonApplication` function](https://nixos.org/manual/nixpkgs/stable/#topythonapplication-function).

Still, we need to think about how to handle backward compatibility. We may want `pkgs.plover` to be the Python application of `python3Packages.plover`, but `plover` used to be a set containing `plover.stable` and `plover.dev`. We might need some `config.allowAliases` tricks under `pkgs.plover.passthru` to expose the deprecated `plover.stable` and `plover.dev`.

This is not a blocker. Thank you for fixing plover, and I look forward to its merge!
