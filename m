From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/gdm: automatically enable services.displayManager
Date: Sun, 24 Nov 2024 22:26:51 +0000
Message-ID: <358825.r2456816358@nixpkgs.nixlore.dev>
In-Reply-To: <358825@nixpkgs.nixlore.dev>
References: <358825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358825#pullrequestreview-2456816358
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picking this patch solved the following issue:

```
....
       … while evaluating the option `programs.dconf.profiles':

       … while evaluating definitions from `/nix/store/xs9cr5sqahsa10hdbv7bpfj1yliky2x4-source/modules/audio.nix':

       … while evaluating the option `services.displayManager.defaultSession':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sessionNames' missing
       at /nix/store/5jy8s80aq81ih775hy9kf8g857xh9bdn-source/nixos/modules/services/display-managers/default.nix:116:78:
          115|           check = d:
          116|             lib.assertMsg (d != null -> (lib.types.str.check d && lib.elem d cfg.sessionData.sessionNames)) ''
             |                                                                              ^
          117|                 Default graphical session, '${d}', not found.
```

Reviewed-by: MarcelCoding <MarcelCoding@users.noreply.github.com>
