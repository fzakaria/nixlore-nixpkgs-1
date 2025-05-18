From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.openusd: 25.02a -> 25.05; opensubdiv: fix static target path
Date: Sun, 18 May 2025 23:49:14 +0000
Message-ID: <408041.c2889282929@nixpkgs.nixlore.dev>
In-Reply-To: <408041@nixpkgs.nixlore.dev>
References: <408041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408041#issuecomment-2889282929
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing. I was able to reproduce the error by manually building the package. I suspect the issue may be caused by some dependencies of openusd still relying on openimageio_2. I will investigate this further.

---

The changes related to OpenSubdiv mainly address CMake path issues:
- Without the `patch`, CMake generates a nested `/nix/store/foo/nix/store/foo` path.
- Without the `postInstall` step, CMake fails to locate `libosdCPU.a` because we move the files to `$static`.
