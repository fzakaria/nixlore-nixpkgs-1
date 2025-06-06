From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Fri, 06 Jun 2025 17:53:57 +0000
Message-ID: <397475.c2950012329@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2950012329
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks it indeed fixed this issue (I overrwrote `XDG_CACHE_HOME`), but the first error appeared again with the core dump, even with `@spawn`:
```
[ratcornu@skarogne:/etc/nixos]$ nix repl
Nix 2.28.3
Type :? for help.
nix-repl> :lf .
warning: Git tree '/etc/nixos' is dirty
Added 20 variables.

nix-repl> config = nixosConfigurations.skarogne.config

nix-repl> config.systemd.services.peertube.serviceConfig.SystemCallFilter
[
  "~@cpu-emulation @debug @keyring @ipc @memlock @mount @obsolete @privileged @setuid @spawn"
  "pipe"
  "pipe2"
]
```
