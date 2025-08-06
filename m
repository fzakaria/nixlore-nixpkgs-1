From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:22:54 +0000
Message-ID: <380691.rc2258070651@nixpkgs.nixlore.dev>
In-Reply-To: <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258070651
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
> @@ -1,170 +1,253 @@
> -#!/usr/bin/env python
> -
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ nixpkgs-updaters-library ])"

I believe this is more readable:

```suggestion
#!nix-shell -i python3 -p 'python3.withPackages (ps: [ ps.nixpkgs-updaters-library ])'
```
