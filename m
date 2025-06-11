From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Wed, 11 Jun 2025 18:08:32 +0000
Message-ID: <415701.c2963732927@nixpkgs.nixlore.dev>
In-Reply-To: <415701@nixpkgs.nixlore.dev>
References: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701#issuecomment-2963732927
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nix.envVar.NIX_REMOTE = "daemon";` is a fork bomb because current daemons implementations (Lix and probably original C++ Nix) do not prevent `NIX_REMOTE` to be honored when `nix-daemon --daemon` is called, which is **wrong**.
> 
> If it can be detected that an invocation is definitely a fork bomb, then yes, but in all other cases this should just work, for the use case of forwarding a daemon socket, e.g. with different auth/authz settings.

Forwarding a daemon socket happens when you pass `--stdio`, no? This doesn't get passed. So if that flag does not exist, we should have no business honoring `NIX_REMOTE`.
