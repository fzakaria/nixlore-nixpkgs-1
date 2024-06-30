From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.jaxlib: shouldn't force symlinkJoins into RUNPATH
Date: Sun, 30 Jun 2024 16:11:57 +0000
Message-ID: <323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323619
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SymlinkJoins in the context of cuda packages are an ugly hack used at configuration time to accommodate build systems that don't support split outputs ("splayed layouts"). We allow these as a compromise at build time, but we do not want to keep references to the symlink farms in the runtime closures: they are extremely expensive to store, to say nothing of other things.

https://github.com/NixOS/nixpkgs/blob/e6cdd8a11b26b4d60593733106042141756b54a3/pkgs/development/python-modules/jaxlib/default.nix#L436-L444

- Drop `cuda_libs_joined` and `cudnn` from the patchelf rule
- Add individual `getLib p` store paths as needed
- Normally you only need to manually patchelf paths to libraries that are loaded dynamically via `dlopen`. If the dependency is declared in DT_NEEDED, Nix will include the respective RUNPATH automatically


CC @samuela

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323619
