From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron_31-bin: mark as insecure because it's EOL, electron-source.electron_31: remove as it's EOL
Date: Wed, 15 Jan 2025 12:28:53 +0000
Message-ID: <370758.c2592682435@nixpkgs.nixlore.dev>
In-Reply-To: <370758@nixpkgs.nixlore.dev>
References: <370758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370758#issuecomment-2592682435
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why webcord-vencord is broken, it has been updated and tested.

https://github.com/NixOS/nixpkgs/blob/ae2fb9f1fb5fcf17fb59f25c2a881c170c501d6f/pkgs/top-level/all-packages.nix#L15723-L15725

`webcord` uses `electron`, `webcord-vencord` uses `electron_31`.

Also, you don't want to set `electron = electron` (as done for `webcord`).
The override is both redundant (`electron` is already `electron`) and risky (because `electron` will be `electron_34` instead of `electron_33` very soon).

Both should be `electron = electron_33`.
