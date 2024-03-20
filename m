From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Wed, 20 Mar 2024 06:56:17 +0000
Message-ID: <293326.c2008811760@nixpkgs.nixlore.dev>
In-Reply-To: <293326@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#issuecomment-2008811760
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did take another look for unnecessary files: `env-vars`: A remnant from the nix build process `systemd.service`: Currently unusable as it isn't patched. Either
> 
>     1. Move it to `$out/lib/systemd/` and patch  `ExecStart` Arguments, so you can just do `systemd.packages = [ pkgs.technitium-dns-server ]` on nixos.
> 
>     2. Remove it, and the potential nixos module would recreate in nix code.

I removed both files. In the future, a nixos module might come in handy.

Thank you for your review and for the hints! I'm glad it's working for you.
