From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] forgejo: refactor to support multiple versions, 7.0.5 -> 8.0.0, forgejo-lts: init at 7.0.6
Date: Wed, 31 Jul 2024 13:50:45 +0000
Message-ID: <331187.c2260576946@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187#issuecomment-2260576946
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New files need to be formatted now.

The file [it's complaining about](https://github.com/NixOS/nixpkgs/actions/runs/10172939034/job/28136256440?pr=331187) is `generic.nix`, a file that has been renamed and isn't new.
I believe this is either a regression or a false positive.
@infinisil can you please comment on that?
```
Ignoring file nixos/modules/services/misc/forgejo.nix because it's not formatted in the base commit
Ignoring file nixos/tests/all-tests.nix because it's not formatted in the base commit
Ignoring file nixos/tests/forgejo.nix because it's not formatted in the base commit
pkgs/by-name/fo/forgejo/generic.nix: not formatted
Ignoring file pkgs/by-name/fo/forgejo/package.nix because it's not formatted in the base commit
Ignoring file pkgs/top-level/all-packages.nix because it's not formatted in the base commit
Some new/changed Nix files are not properly formatted
Please run the following in `nix-shell`:
nixfmt 'pkgs/by-name/fo/forgejo/generic.nix'
Error: Process completed with exit code 1.
```
---
@ambroisie

> My one question is whether we should default to `forgejo-lts` always, or have something similar to Nextcloud:
>
>     * each package is named explicitly with its major version (`forgejo_7`, `forgejo_8`, potentially an alias from `forgejo_lts` to `forgejo_7`).
>
>     * set the `package` default depending on `system.stateVersion`, with warnings when the package is "too old".

Unlike Nextcloud, Forgejo does not have overlapping releases, so I am not quite sure what would be the benefit of doing it that way.
See <https://forgejo.org/docs/latest/developer/release/>.
Would you mind commenting on the benefits when adopting your suggested approach?
