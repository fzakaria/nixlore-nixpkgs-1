From: "Sk7Str1p3" <Sk7Str1p3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: millennium
Date: Fri, 14 Feb 2025 16:10:30 +0000
Message-ID: <382086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382086
X-GitHub-Login: Sk7Str1p3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

Millennium is an open-source low-code modding framework to create, manage and use themes/plugins for the desktop Steam Client without any low-level internal interaction or overhead.

### Upstream homepage

https://github.com/shdwmtr/millennium

### Source URL

https://github.com/shdwmtr/millennium

### License

mit

### Platforms

x86_64-linux

### Additional context

i already have partially working draft expression. it is buildable but i cant run it with steam-run

```Nix
{
  stdenv_32bit,
  python311,
  fetchFromGitHub,
  curl,
  cmake,
  ninja,
  steam-run,
  bash,
  lib,
}:
stdenv_32bit.mkDerivation rec {
  pname = "millennium";
  version = "2.17.2";

  src = fetchFromGitHub {
    owner = "Sk7Str1p3"; #my fork with nix support and minor fixes. use original source instead
    repo = "millennium";
    rev = "6ee8be90e29c0907c21fe5c5670efaa17d1a7574";
    sha256 = "sha256-NYzX0Cc0Fdbj7PSW3ys4AnjxH/5UHB7/dGGefqCrz6Q=";
    fetchSubmodules = true;
  };

  #src = ./.;
  buildInputs = [
    python311
    curl
    cmake
    ninja
  ];

  configurePhase = ''
    cmake -G Ninja
  '';
  installPhase = ''
    cmake --install . --prefix $out
    mv $out/bin/millennium $out/bin/millennium-cli
    cp ${src}/scripts/posix/start.sh $out/bin/millennium
  '';
  postFixup = ''
    substituteInPlace $out/bin/millennium \
      --replace '${bash}/bin/bash' '${steam-run}/bin/steam-run bash' \
      --replace '/usr/lib/millennium' '../lib' \
      --replace '/usr/lib/steam/steam' '~/.steam/steam/steam.sh'
  '';
  NIX_CFLAGS_COMPILE = ["-isystem ${python311}/include/${python311.libPrefix}"];
  NIX_LDFLAGS = ["-l${python311.libPrefix}"];

  meta = with lib; {
    maintainers = with maintainers; [Sk7Str1p3];
  };
}
```


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382086
