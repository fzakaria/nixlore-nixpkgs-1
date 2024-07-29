From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 22:42:45 +0000
Message-ID: <313497.c2257133267@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257133267
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's completely unnecessary to use `resholve` here.

Rather than using some tooling that uses some hidden magic, isn't properly documented, and only one person knows how to use correctly, let's stick with standard builders. Since we're calling `shellcheck` manually anyway, the benefit of using `writeShellApplication` is gone, so we can fall back to the well-known `stdenvNoCC.mkDerivation`.

(Could use `runCommand` as well, but I believe this would be easier to override.)

Pushed a fix for that, as well as the manpage issue below:
```
$ result/bin/nixos-option --help
/nix/store/k46l5ki5ppfsrbz0wpzxs707zxk9s669-man-db-2.12.1/bin/man: /nix/store/qg0qhvikfg846fq0l9iqrqbfflm223iv-nixos-option-unresholved-0/share/man/man8/nixos-option.8: No such file or directory
```
