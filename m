From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Mon, 02 Dec 2024 19:39:32 +0000
Message-ID: <359941.rc1866507965@nixpkgs.nixlore.dev>
In-Reply-To: <359941.patch.51062357d64e@nixpkgs.nixlore.dev>
References: <359941@nixpkgs.nixlore.dev> <359941.patch.51062357d64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941#discussion_r1866507965
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -360,52 +363,30 @@ in
>        directory,
>        ...
>      }:
> +    assert pathIsDirectory directory;

Removing this makes the installer test work, tested locally with `nix-build -A nixosTests.installer.simple`. I believe this might be related to https://github.com/NixOS/nix/issues/11681.
