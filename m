From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 21:49:51 +0000
Message-ID: <384099.c2683374292@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683374292
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree that there should be an intensional definition of what "nix implementation for use in nixpkgs" means and an attribute for it, and it doesn't have to be `pkgs.nix`, and that that definition is related to the CLI, but regardless of how we choose to do that, this PR is a first step in that future by fixing the problem that you cannot test `nix` master on client systems that install a pile of tools *even if those tools want `nixos/nix` specifically as pkgs.nix*.

The definition of `nixForLinking` is in terms of what it means for packagers as a stability guarantee: "this package is expected to be compatible with the current stable pkgs.nix and nothing else". This is as opposed to a hypothetical stability expectation for `pkgs.nix` which is "the CLI is compatible with whatever `nixos/nix` ships but without being a specific version" (not saying that this *is* the stability expectation; it is merely a hypothetical unwritten one based on what I have seen in practice; a better one can be written down as future work!).
