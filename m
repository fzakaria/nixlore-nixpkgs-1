From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: go via the Nix daemon even as `root`
Date: Tue, 10 Jun 2025 22:45:02 +0000
Message-ID: <415701.c2960749562@nixpkgs.nixlore.dev>
In-Reply-To: <415701@nixpkgs.nixlore.dev>
References: <415701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415701#issuecomment-2960749562
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Well, this is a fork bomb, so back to draft.~~

`nix.envVar.NIX_REMOTE = "daemon";` is a fork bomb because current daemons implementations (Lix and probably original C++ Nix) do not prevent `NIX_REMOTE` to be honored when `nix-daemon --daemon` is called, which is **wrong**.

Ensuring that only `sessionVariables` export it should do the job, but I will wait until Lix lands this somewhere in a released version.
