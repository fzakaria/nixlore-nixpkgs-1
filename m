From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Sun, 13 Aug 2023 16:51:09 +0000
Message-ID: <327854.c2232712958@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712958
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapper script is not an ideal solution.
If `LD_LIBRARY_PATH` is set in a wrapper of `python` to locate `libstdc++`, `python` will be able to load a package in `manylinux` ABI. However, any Python code to start a new subprocess will fail if the subprocess was compiled with a different version of `glibc` or `libstdc++`, no matter if the executable of the subprocess is from Ubuntu or nixpkgs.
