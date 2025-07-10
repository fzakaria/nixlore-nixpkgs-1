From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-remote-build.nix NixOS module does not allow configuring ssh port
Date: Thu, 10 Jul 2025 14:41:58 +0000
Message-ID: <385924.c3057751427@nixpkgs.nixlore.dev>
In-Reply-To: <385924@nixpkgs.nixlore.dev>
References: <385924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385924#issuecomment-3057751427
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a nixpkgs/NixOS issue. Nix the package manager does not support configuring different ports in `/etc/nix/machines` which this module is generating.

Instead, you could use the global ssh client config via `programs.ssh.extraConfig` and even define a custom alias/hostname for your build host to configure ssh as you wish for your specific remote build scenario.
