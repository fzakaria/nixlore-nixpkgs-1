From: "mcrocker" <mcrocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkdocs-awesome-pages-plugin
Date: Tue, 23 Jul 2024 16:44:03 +0000
Message-ID: <329191.c2245734810@nixpkgs.nixlore.dev>
In-Reply-To: <329191@nixpkgs.nixlore.dev>
References: <329191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329191#issuecomment-2245734810
X-GitHub-Login: mcrocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, building from the merge commit does not solve the problem:

```
  pkgs = import (builtins.fetchGit {
        name = "nixos-unstable-2024-07-09T07:07-05:00"; # PR #320709
        url = https://github.com/nixos/nixpkgs/;
        rev = "9984f09bb1b658a282dda02ff160cf8ae90c8c9d";
  }) {};
```

This shouldn't be too surprising since it still pulls the same version of the plugin, but I figured it would be worth a try as a possible work-around.
