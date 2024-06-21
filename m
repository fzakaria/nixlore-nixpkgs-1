From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runtime failure: reuse
Date: Fri, 21 Jun 2024 18:16:33 +0000
Message-ID: <321476.c2183222160@nixpkgs.nixlore.dev>
In-Reply-To: <321476@nixpkgs.nixlore.dev>
References: <321476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321476#issuecomment-2183222160
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use it from `nix shell`/`nix-shell`, NixOS config / HM or some other way ?
And is there particular command/template that fails ?

Tried myself and it seems to work from (nix-shell, directly from `/nix/store..` path and from `systemPackages`):
```bash
readlink $(which reuse)
/nix/store/qwh3j35j9y6hr21iwxw4qri4rgqhdqj2-python3.11-reuse-3.0.2/bin/reuse

touch test.js
reuse annotate --license "GPL-CC-1.0" ./test.js --style jinja
Successfully changed header of test.js

cat test.js
{#
SPDX-License-Identifier: GPL-CC-1.0
#}
```
Also tried with `--template` and empty `.reuse/templates/test.jinja2` (looking at code I assume that should be the thing that triggers it).
But even with `--debug` it does not output whether it found my template or not, thought annotation changed to empty `{# #}`, so I assume it works as well.
