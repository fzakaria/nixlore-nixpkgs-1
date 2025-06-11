From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Wed, 11 Jun 2025 19:35:35 +0000
Message-ID: <415701.c2963941754@nixpkgs.nixlore.dev>
In-Reply-To: <415701@nixpkgs.nixlore.dev>
References: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701#issuecomment-2963941754
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose you could create a new socket, without `--stdio`. I'm currently using a custom binary for that, but that should all be possible in the CLI.

I guess the question that must be answered then is what are the current guarantees that make someone able to run multiple Nix daemons with the main daemon code path which does the systemd socket activation etc.

That code path makes use of `NIX_REMOTE` to open the uncached store, which, when the special value `daemon` is used, means that it uses the ambient `settings.nixDaemonSocketFile` which defaults to `NIX_DAEMON_SOCKET_PATH` *OR* the default socket path from the nix state dir (which defaults to `NIX_STATE_DIR` *OR* the default Nix state dir at compile time).

If you spawn a daemon (no `stdio`) that inherits from session variables (e.g. as part of early PAM setup, etc.), you will get `NIX_REMOTE=daemon`, on a NixOS system, this means that you are running the nix-daemon.service and another nix-daemon, to avoid overwriting the socket of that specific Nix daemon, you absolutely need to alter `NIX_DAEMON_SOCKET_PATH` *OR* `NIX_STATE_DIR`, probably the latter.

In this scenario, `NIX_REMOTE=daemon` means yourself again and this is creating a fork bomb again, from what I see.

**But**, what would be the meaning to honor `NIX_REMOTE=daemon` in this scenario? You changed `NIX_DAEMON_SOCKET_PATH` indirectly, so the only thing that makes sense is that your custom binary needs to write `NIX_REMOTE=....` that is not daemon.

So I think this proves that without `--stdio`, `NIX_REMOTE=daemon` should not be honored, even if this is not nix-daemon.service.

(reasoning that could be wrong, I'm debugging Nix protocol stuff.)
