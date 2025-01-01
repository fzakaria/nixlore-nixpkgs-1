From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Wed, 01 Jan 2025 00:23:58 +0000
Message-ID: <348396.c2566769375@nixpkgs.nixlore.dev>
In-Reply-To: <348396@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#issuecomment-2566769375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping `no-stdout-log`, `syslog` and adding `verbose` gives a more interesting log at least.

If you have the the time/motivation, my suggestions is to copy and modify the module a la

```nix
  disabledModules = [ "services/networking/coturn.nix" ];
  imports = [ ./module.nix ];
