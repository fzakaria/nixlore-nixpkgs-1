From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python311Packages.ratarmountcore: 0.6.0 -> 0.6.3
Date: Wed, 06 Mar 2024 22:25:55 +0000
Message-ID: <293224.c1981943119@nixpkgs.nixlore.dev>
In-Reply-To: <293224@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224#issuecomment-1981943119
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed the 0.6.3 version.

My debugging adventure got even weirder. I was not able reproduce the `os.fork` error on the 16 GB system when using a local development build nix shell and running the test manually. Commands inside the NixOS Docker container:
```bash
git clone https://github.com/mxmlnkn/ratarmount.git
cd ratarmount/core
vim shell.nix
    with import <nixpkgs> {};
    with python311Packages;

    buildPythonPackage rec {
      name = "ratarmountcore";
      src = ".";
      dependencies = [ 
        indexed-gzip indexed-bzip2 indexed-zstd python-xz rapidgzip rarfile pytest mypy pylint zstandard zstd 
      ];
      propagatedBuildInputs = [ pkgs.libsndfile ];
    }
nix-env -iA nixpkgs.zstd
nix-shell shell.nix
    python3 -c 'import ratarmountcore as rmc; print(rmc.__version__)'  # 0.6.3
    sed -i 's|0[.]6[.]3|0.6.4|' ratarmountcore/version.py
    python3 -c 'import ratarmountcore as rmc; print(rmc.__version__)'  # 0.6.4
    python3 -m pytest tests/test_BlockParallelReaders.py
```
The last commands runs without problem and htop shows ~300MB of virtual memory and 50MB RSS. This is in contrast to the pytest called via `nix-build` command, which gobbles up 5-30GB of virtual memory and ~200MB RSS.

![Screenshot_2024-03-06_22-42-34](https://github.com/NixOS/nixpkgs/assets/6842824/efe66b85-1716-4bbe-82c6-df34627e1516)

This convinces me that it is not a problem solely on my side. There seem to be multiple issues (nix, Python multiprocessing, Docker?, ratarmountcore) colliding to produce this problem.

I opted for disabling the test to avoid issues on "low"-memory systems.
