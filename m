From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: Frameworks 6.2.x -> 6.3
Date: Sun, 23 Jun 2024 18:22:24 +0000
Message-ID: <318031.c2185261293@nixpkgs.nixlore.dev>
In-Reply-To: <318031@nixpkgs.nixlore.dev>
References: <318031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318031#issuecomment-2185261293
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context:

Broken:
```
nix build --no-link --print-build-logs --impure --expr 'let p = builtins.getFlake "github:nixos/nixpkgs/nixpkgs-unstable"; pkgs = p.legacyPackages.${builtins.currentSystem}; in pkgs.kdiff3.overrideAttrs { src = builtins.fetchGit "https://github.com/KDE/kdiff3.git"; }'
```

With:

```
kdiff3> CMake Error at CMakeLists.txt:26 (find_package):
kdiff3>   Could not find a configuration file for package "ECM" that is compatible
kdiff3>   with requested version "5.249.0".
kdiff3>   The following configuration files were considered but not accepted:
kdiff3>     /nix/store/7hgqk2kc4jkh0lly1mzay2vh3bbm4z8m-extra-cmake-modules-5.116.0/share/ECM/cmake/ECMConfig.cmake, version: 5.116.0
kdiff3>
kdiff3> -- Configuring incomplete, errors occurred!
```

I was wrong about requiring ≥6.x -- it apparently just wants 5.249.0.
