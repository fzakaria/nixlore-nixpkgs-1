From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] miniforge: added default.nix
Date: Fri, 27 Dec 2024 06:55:37 +0000
Message-ID: <368381.c2563388371@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381#issuecomment-2563388371
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking a little closer at the miniforge repository, it doesn't seem like a traditional python package you would install through pip (or a similar tool), which means you will have to move it to `pkgs/by-name/mi/miniforge/package.nix`.

However, the project seems to only contain some installations scripts. The first one uses seems to [invoke `scripts/build.sh` through docker](https://github.com/conda-forge/miniforge/blob/a65a981af7f271692e1ff344edfc8d0657b852e6/build_miniforge.sh#L34), which is not what we want. That build script fetch dependencies using mamba, meaning that it isn't compatible to declarative nix builder nature.

In the current state, this derivation does not build properly. The symlink is not right and you are copying the repository source into the output:

```sh
[$] nix-build -A miniforge # after moving it to pkgs/by-name
/nix/store/bdcm48cc4mh6jhxns6sgca3b3qwvjgq1-miniforge-24.11.0-0
[$] tree result
result
├── bin
│   └── miniforge-conda -> ../miniforge3/bin/conda
├── build_miniforge_osx.sh
├── build_miniforge.sh
├── build_miniforge_win.sh
├── docs
│   ├── releases.py
│   ├── requirements.txt
│   └── templates
│       └── all-releases.html
├── LICENSE
├── Miniforge3
│   ├── construct.yaml
│   ├── mambaforge_deprecation.bat
│   ├── mambaforge_deprecation.sh
│   ├── pypy_deprecation.bat
│   └── pypy_deprecation.sh
├── README.md
└── scripts
    ├── build.sh
    └── test.sh
```
