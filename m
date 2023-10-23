From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] setuptools-rust-hook: Use correct python for cross
Date: Mon, 23 Oct 2023 08:16:05 +0000
Message-ID: <262123.c1774659626@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123#issuecomment-1774659626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could work around it by doing `pyBin = "python${python.pythonVersion}";`
but then
`#error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."`
for some reason, even though
```
declare -x PYO3_CROSS_INCLUDE_DIR="/nix/store/h4ja6mc0f8r6qnyil5vi0mjwcv4jb8y2-python3-armv7l-unknown-linux-gnueabihf-3.11.5/include/python3.11"
declare -x PYO3_CROSS_LIB_DIR="/nix/store/h4ja6mc0f8r6qnyil5vi0mjwcv4jb8y2-python3-armv7l-unknown-linux-gnueabihf-3.11.5/lib/python3.11"
declare -x PYO3_PYTHON="python3.11"
```

The hook for the wrong host is dragging in the python to nativeBuildInputs via propagation but that shouldn't be the issue.   

Currently building on staging with no binfmt to see if there's something missing on master
