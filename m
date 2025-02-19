From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: obj2tiles
Date: Wed, 19 Feb 2025 15:31:37 +0000
Message-ID: <383412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383412
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

 Converts OBJ files to OGC 3D tiles by performing splitting, decimation and conversion 

### Upstream homepage

https://github.com/OpenDroneMap/Obj2Tiles

### Source URL

https://github.com/OpenDroneMap/Obj2Tiles

### License

AGPL-3.0

### Platforms

_No response_

### Additional context

Looking for help to package Obj2Tiles before submitting a PR. Pinging @drupol following [this conversation](https://mathstodon.xyz/@Pol/113996406511850181), thanks :)

Here's what I've wrote as `package.nix` :

```nix
{ lib, buildPythonPackage, fetchFromGitHub, pkgs }:

buildPythonPackage rec {
  pname = "Obj2Tiles";
  version = "1.0.13";

  src = fetchFromGitHub {
    owner = "OpenDroneMap";
    repo = "Obj2Tiles";
    rev = version;
    sha256 = "04hwipsbwvwg3y9y4chx1y9sywsyjwyqqcc0i5yfi1hmd430pcqql";
  };

  nativeBuildInputs = with pkgs; [ dotnetCorePackages.sdk_8_0_3xx ];

  buildPhase = ''
    cd Obj2Tiles
    dotnet build -c Release
  '';

  meta =  {
    description = "Converts OBJ files to OGC 3D tiles by performing splitting, decimation and conversion";
    homepage = "https://github.com/OpenDroneMap/Obj2Tiles";
    license = lib.licenses.agplv3;
    maintainers = with lib.maintainers; [ mapperfr ];
  };
}
```

I assume that inputs are missing but I don't know how to find what I need to add as inputs. 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383412
