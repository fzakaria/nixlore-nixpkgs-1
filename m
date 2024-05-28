From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Tue, 28 May 2024 14:22:21 +0000
Message-ID: <303597.c2135345269@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2135345269
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the failure only with the "local" store, and not with `nix-daemon`.

- `sudo nix build -v /nix/store/ka57crrs6yxvvg6iisz1id0ngsr8r8mi-vm-test-run-nixosTest-test.drv^out`
  - runs as root
  - defaults to local store without going through nix-daemon
  - hangs
- `sudo env NIX_REMOTE=daemon nix build -v /nix/store/ka57crrs6yxvvg6iisz1id0ngsr8r8mi-vm-test-run-nixosTest-test.drv^out`
  - succeeds

This suggests that the Nix `LocalStore`'s build implementation does not set up / sanitize its environment properly.
