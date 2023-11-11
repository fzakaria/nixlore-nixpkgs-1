From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microbin: import few fixes from PRs
Date: Sat, 11 Nov 2023 19:18:08 +0000
Message-ID: <266554.rc1390273675@nixpkgs.nixlore.dev>
In-Reply-To: <266554.patch.3c28c4ea38cc@nixpkgs.nixlore.dev>
References: <266554@nixpkgs.nixlore.dev> <266554.patch.3c28c4ea38cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266554#discussion_r1390273675
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microbin/default.nix b/pkgs/servers/microbin/default.nix
> @@ -21,6 +23,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-7GSgyh2aJ2f8pozoh/0Yxzbk8Wg3JYuqSy/34ywAc2s=";
>  
> +  patches = lib.optionals (!noPatches) [ ./211.patch ./215.patch ];

Can we not just `fetchpatch` these?

```suggestion
  patches = [
    # Some short explanation of the changes here
    # https://github.com/szabodanika/microbin/pull/211
    (fetchpatch {
      name = "0001-microbin-pull-211.patch";
      url = "https://github.com/szabodanika/microbin/compare/b8a0c5490d681550d982ad02d67a1aaa0897f503..3b0c025e9b6dc1ca69269541940bdb53032a048a.patch";
      hash = "";
    })

    # Same for second patch here
  ];
```
