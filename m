From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.pyqt5
Date: Wed, 09 Apr 2025 11:13:05 +0000
Message-ID: <383885.c2789329988@nixpkgs.nixlore.dev>
In-Reply-To: <383885@nixpkgs.nixlore.dev>
References: <383885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383885#issuecomment-2789329988
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behaves strangely when I try to apply patches. When I patch the code (even with something minimal like adding a log message), the output directory structure changes significantly. Instead of getting the expected structure:
```sh
/nix/store/arsgj82i7lkvx26ma5768pl0g8gdmzih-python3.12-pyqt5-5.15.10/(bin, lib)
/nix/store/arsgj82i7lkvx26ma5768pl0g8gdmzih-python3.12-pyqt5-5.15.10.check/(bin, lib)
```
I'm getting just wheel files:
```sh
/nix/store/farn4a69zr4lj7ar4657b4qykf0winwx-python3.12-pyqt5-5.15.10-dist/PyQt5-5.15.10-cp39-abi3-manylinux_2_17_x86_64.whl
/nix/store/farn4a69zr4lj7ar4657b4qykf0winwx-python3.12-pyqt5-5.15.10-dist.check/PyQt5-5.15.10-cp39-abi3-manylinux_2_17_x86_64.whl
```
The strange thing is that when I examine the result folder, it appears to contain the correct files and directories. Any ideas what might be causing this behavior when applying patches to PyQt5?"
