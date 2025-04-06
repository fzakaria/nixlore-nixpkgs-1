From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/gale: can't use it
Date: Sun, 06 Apr 2025 16:59:22 +0000
Message-ID: <396148.c2781512190@nixpkgs.nixlore.dev>
In-Reply-To: <396148@nixpkgs.nixlore.dev>
References: <396148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396148#issuecomment-2781512190
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's say someone uses a normal debian system and has Steam installed on it via the non-nix method.

They want to check out `gale`, but the debian package doesn't exist or is outdated: so they use nixpkgs instead.
Not sure why using or not using flakes is relevant...

In any case: I personally would not like `steam` to be part of the default closure of `gale`, because it is unfree, so it wouldn't get built by hydra.

Sadly, if we add a `defaultSteamExePath ? null` argument to the `.override` interface, if you override the path you would need to rebuild `gale`, which pretty slow.
