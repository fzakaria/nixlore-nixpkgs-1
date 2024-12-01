From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] philipstv: init at 2.1.1
Date: Sun, 01 Dec 2024 12:41:27 +0000
Message-ID: <359886.c2509750453@nixpkgs.nixlore.dev>
In-Reply-To: <359886@nixpkgs.nixlore.dev>
References: <359886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359886#issuecomment-2509750453
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I tried that but then package build fails with `lib.customisation.callPackageWith: Function called without required argument "appdirs" at /nix/store/3pv64q5kldyiya14xclr65vjffy9332l-source/pkgs/by-name/ph/philipstv/package.nix:14`. If I try to fix it by adding the following to `all-packages.nix`:
```nix
philipstv = python3Packages.callPackage ../by-name/ph/philipstv/package.nix { };
```
The [`nixpgs-vet` job fails](https://github.com/NixOS/nixpkgs/actions/runs/12105437455/job/33750027718?pr=359886) with:
```
 - Because pkgs/by-name/ph/philipstv exists, the attribute `pkgs.philipstv` must be defined like

    philipstv = callPackage ./../by-name/ph/philipstv/package.nix { /* ... */ };

  However, in this PR, a different `callPackage` is used. See the definition in pkgs/top-level/all-packages.nix:18479:

    philipstv = python3Packages.callPackage ../by-name/ph/philipstv/package.nix { };
```

I don't know where to go from here so I reverted this to the previous solution for now. I'm open for suggestions though.
