From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron_31-bin: mark as insecure because it's EOL, electron-source.electron_31: remove as it's EOL
Date: Wed, 15 Jan 2025 12:12:30 +0000
Message-ID: <370758.c2592623418@nixpkgs.nixlore.dev>
In-Reply-To: <370758@nixpkgs.nixlore.dev>
References: <370758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370758#issuecomment-2592623418
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright then, the `electron_31` is now officially EOL.

I rebased this PR to resolve the merge conflict and also included a final `31.7.6` -> `31.7.7` bump for `-bin` and `-chromedriver` only.

https://github.com/electron/electron/releases/tag/v31.7.7

I intend to merge and backport this in a few hours or so.

The remaining and thus affected consumers of `electron_31` are `feishin`, `webcord-vencord` and `zap-chip-gui` as per:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370758`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- electron_31
- electron_31-bin
- feishin
- webcord-vencord
- zap-chip-gui

  :white_check_mark: 1 package built:

- electron-chromedriver_31

Note that as outlined in the opening PR comment, users of those packages will be presented with an eval error detailing how to opt-in.

PS: We should probably make `electron-chromedriver` inherit the version range for EOL (or any `meta.knownVulnerabilities` really) from `electron` in the future.
