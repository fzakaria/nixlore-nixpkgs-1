From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 27 Mar 2024 04:17:34 +0000
Message-ID: <298983.c2021894825@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2021894825
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior of `toString` and `"${}"` are sufficiently different that changing it in systemd-lib.nix will be a little more complicated.

```nix
{ X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers-${name}" (lib.pipe config.restartTriggers [
  lib.flatten
  (map (x: if lib.isPath x then "${x}" else x))
  toString
])}"; } 
```

This is because toString can [directly stringify many more types](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-toString) compared to [string interpolation](https://nixos.org/manual/nix/stable/language/string-interpolation#interpolated-expression).

If you don't see any issues with this, I'll update the PR to do this for both `X-Restart-Triggers` and `X-Reload-Triggers`.
