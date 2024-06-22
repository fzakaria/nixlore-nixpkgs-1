From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Sat, 22 Jun 2024 23:08:11 +0000
Message-ID: <321851.c2184235761@nixpkgs.nixlore.dev>
In-Reply-To: <321851@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#issuecomment-2184235761
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the pkgs/by-name check:

```
- Because pkgs/by-name/pr/prismlauncher exists, the attribute `pkgs.prismlauncher` must be defined like

    prismlauncher = callPackage ./../by-name/pr/prismlauncher/package.nix { /* ... */ };

  However, in this PR, a different `callPackage` is used. See the definition in pkgs/top-level/all-packages.nix:36927:

    prismlauncher = kdePackages.callPackage ../by-name/pr/prismlauncher/package.nix { };
 ```

is this not allowed when migrating to by-name? or a false positive?
