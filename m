From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add option to load pool credentials into kernel keyring
Date: Fri, 19 Jul 2024 21:41:16 +0000
Message-ID: <324918.r2189374693@nixpkgs.nixlore.dev>
In-Reply-To: <324918@nixpkgs.nixlore.dev>
References: <324918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324918#pullrequestreview-2189374693
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger mentioned this PR in #309823, but this won't help there since the keyring name is different between pools. I wonder if we should do like `systemd-cryptsetup` does and just set the key name to a constant by default? I mean we could even use `cryptsetup` as the key name.

Ideally, IMO, we'd have per-pool options for stuff like this, so the key name could be customized per-pool. But that's a broader refactor I'd like to do some day encompassing more changes than just that, so we probably shouldn't worry about it here.

EDIT: I also definitely think that using the word "store" in the option name should be changed. That word has a scary implication of storing the key somewhere persistent, which of course it doesn't. Maybe just `useKeyringForCredentials`?
