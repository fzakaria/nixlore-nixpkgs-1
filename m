From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `sourcekit-lsp`
Date: Thu, 14 Dec 2023 08:53:06 +0000
Message-ID: <273994.c1855430840@nixpkgs.nixlore.dev>
In-Reply-To: <273994@nixpkgs.nixlore.dev>
References: <273994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273994#issuecomment-1855430840
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected it to this commit:
```
c07620044c7e709bb743853fd6e22f15059b2cad is the first bad commit
commit c07620044c7e709bb743853fd6e22f15059b2cad
Author: Mario Rodas <marsam@users.noreply.github.com>
Date:   Mon Nov 6 04:20:00 2023 +0000

    libuv: 1.46.0 -> 1.47.0

    Changelog: https://github.com/libuv/libuv/releases/tag/v1.47.0

 pkgs/development/libraries/libuv/default.nix | 16 +++-------------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 4 insertions(+), 14 deletions(-)
```
