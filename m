From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cudaPackages.setupCudaHook`: prevent builds with unsupported host compilers
Date: Sat, 04 Jan 2025 15:48:29 +0000
Message-ID: <370879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After first encountering this seemingly upstream issue:

- https://github.com/lammps/lammps/issues/4420

And further on in [this downstream discussion](https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1901764869), we reached the conclusion that for every package using `cudaPackages.cudatoolkit`, (and perhaps other packages from `cudaPackages`?) we should help users avoid build errors with GCC > 13, that are not very understandable, by instructing them to use `cudaPackages.backendStdenv`.

cc @NixOS/cuda-maintainers .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370879
