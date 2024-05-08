From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Wed, 08 May 2024 03:18:30 +0000
Message-ID: <305509.c2099663683@nixpkgs.nixlore.dev>
In-Reply-To: <305509@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#issuecomment-2099663683
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I have said in https://github.com/NixOS/nixpkgs/pull/309064, by-name is not compatible with custom `callPackage`.
The inherit list was better before.

Look at the error in CI:

```
Run if result/bin/nixpkgs-check-by-name --base "$base" .; then
- Because pkgs/by-name/pc/pcsx2 exists, the attribute `pkgs.pcsx2` must be defined like

    pcsx2 = callPackage ./../by-name/pc/pcsx2/package.nix { /* ... */ };

  However, in this PR, a different `callPackage` is used. See the definition in pkgs/top-level/all-packages.nix:2752:

    pcsx2 = qt6Packages.callPackage ../by-name/pc/pcsx2/package.nix {
      shaderc = shaderc.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (fetchpatch {
            url = "file://${pcsx2.src}/.github/workflows/scripts/common/shaderc-changes.patch";
            hash = "sha256-cD/gZwo7ARoePbEsHGHV34sx6MomfNOM7BSZDH1NlZM=";
            excludes = [
              "CHANGES"
              "CMakeLists.txt"
              "libshaderc/CMakeLists.txt"
            ];
          })
        ];
      });
    };
```
