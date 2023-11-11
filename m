From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Sat, 11 Nov 2023 21:36:51 +0000
Message-ID: <266324.c1806923103@nixpkgs.nixlore.dev>
In-Reply-To: <266324@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#issuecomment-1806923103
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installShellfiles` is pointless if you're not using it. I suggest something like this:

```nix
{ fetchCrate
, installShellFiles
, lib
, go-md2man
, pkg-config
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
  pname = "bk";
  version = "0.6.0";

  src = fetchCrate {
    inherit pname version;
    hash = "sha256-rSMvx/zUZqRRgj48TVVG7RwQT8e70m0kertRJysDY4Y=";
  };

  cargoHash = "sha256-pE5loMwNMdHL3GODiw3kVVHj374hf3+vIDEYTqvx5WI=";

  nativeBuildInputs = [ go-md2man installShellFiles pkg-config ];

  postBuild = ''
    go-md2man --in README.md --out bk.1
  '';

  postInstall = ''
    installManPage bk.?
  '';

  meta = with lib; {
    homepage = "https://github.com/aeosynth/bk";
    description = "a terminal epud reader written in rust";
    license = licenses.mit;
    maintainers = with maintainers; [ vuimuich ];
    mainProgram = "bk";
  };
}
```
