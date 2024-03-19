From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Tue, 19 Mar 2024 21:09:51 +0000
Message-ID: <293326.r1947401884@nixpkgs.nixlore.dev>
In-Reply-To: <293326@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#pullrequestreview-1947401884
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing, everything seems to work correctly, once I knew how to change the config location and remembered that I needed to run it with sudo to bind to the privileged DNS Port.

I did take another look for unnecessary files:
`env-vars`: A remnant from the nix build process
`systemd.service`: Currently unusable as it isn't patched. Either
1. Move it to `$out/lib/systemd/` and patch  `ExecStart` Arguments, so you can just do `systemd.packages = [ pkgs.technitium-dns-server ]` on nixos.
2. Remove it, and the potential nixos module would recreate in nix code.
