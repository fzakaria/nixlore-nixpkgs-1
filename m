From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve `pkgs/by-name` code, minor fix
Date: Thu, 08 Feb 2024 01:30:44 +0000
Message-ID: <287083.c1933224322@nixpkgs.nixlore.dev>
In-Reply-To: <287083@nixpkgs.nixlore.dev>
References: <287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287083#issuecomment-1933224322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hraban The intuitive explanation is that for any `pkgs/by-name/fo/foo`, the corresponding attribute `pkgs.foo` should ideally be defined as `callPackage pkgs/by-name/fo/foo/package.nix { }`. This means that there's a one-to-one mapping from attributes to files without any other necessary context:
- `pkgs.foo` is defined in `pkgs/by-name/fo/foo/package.nix`
- `pkgs/by/name/fo/foo/package.nix` defines `pkgs.foo`

In reality we still need to allow customising the `{ }` argument in `all-packages.nix`. In order to keep the necessary context minimal, CI checks that all definitions for packages in `pkgs/by-name` look like `callPackage pkgs/by-name/fo/foo <attrs>`, where only `<attrs>` can change.
