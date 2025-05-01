From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 20:25:40 +0000
Message-ID: <309327.c2845696410@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2845696410
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `--arg` is passed to nixpkgs, not the package override. Try this instead:
```shell
nix-build -E 'with import ./. {}; olympus.override { skipHandlerCheck = true; }'
```
Or this:
```shell
nix build --impure --expr 'with import ./. {}; olympus.override { skipHandlerCheck = true; }'
```
