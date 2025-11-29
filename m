From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains: rename pycharm-professional to pycharm, prepare community deprecation
Date: Sat, 29 Nov 2025 01:23:04 +0000
Message-ID: <412971.c3590778752@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971#issuecomment-3590778752
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With that it might make more sense to name then `pycharm` and `pycharm-oss` etc.?

SGTM.

My preference would be to make `-community` an alias for `-oss` (with a `warnOnInstantiate`). The warning should mention that `oss` is not the _exact_ same thing as a "community edition", because JetBrains have re-structured the upstream projects.

Otherwise, if you don't want to do an alias, making the old names `throw` would also be acceptable, so long as they mention the new `-oss` replacement.

Either way, an alias that warns or an attr that throws should only be defined when `config.allowAliases = true`. The easiest way to do that is moving the attrs to `pkgs/top-level/aliases.nix`, however you can also check `config.allowAliases` manually elsewhere in-tree if preferred.

---

An alternative naming scheme would be to have `package` and `package-unfree`. This matches what many other packages do in nixpkgs.

That'd be a bit harder to implement renames/warnings for, since the existing (e.g.) `pycharm` attr would transition from being unfree to free, while the existing unfree package would be moved to `pycharm-unfree`.
