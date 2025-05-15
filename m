From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: deprecate zotero_7 alias
Date: Thu, 15 May 2025 09:41:48 +0000
Message-ID: <407297.c2883204594@nixpkgs.nixlore.dev>
In-Reply-To: <407297@nixpkgs.nixlore.dev>
References: <407297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407297#issuecomment-2883204594
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, this should be removed. This was to ensure that the config of other users does not break in the PR I did back then, but it should have been marked as deprecated. So maybe change it to zotero as you did right now, but make it deprecated? I'm not sure how to do that or if that is even a thing.

In that case it should be removed from `all-packages.nix` and added to `pkgs/top-level/aliases.nix` as

```nix
zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-05-15
```
