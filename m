From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: directly pass cargoRoot to fetcher
Date: Mon, 21 Apr 2025 11:34:51 +0000
Message-ID: <373541.c2818236137@nixpkgs.nixlore.dev>
In-Reply-To: <373541@nixpkgs.nixlore.dev>
References: <373541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373541#issuecomment-2818236137
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run the following to test that it actually still can re-generate the FOD.

```
nix build .#{ccextractor,ibus-engines.openbangla-keyboard,kdePackages.akonadi-search,kdePackages.kdepim-addons,opengamepadui,python313Packages.bcrypt,python313Packages.biliass,python313Packages.libcst,python313Packages.temporalio,ruby,surrealist,wealthfolio}.cargoDeps.vendorStaging --rebuild
```

(I have left out `ceph`'s inner derivations because they are not exposed directly)
