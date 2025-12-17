From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 17 Dec 2025 11:34:23 +0000
Message-ID: <412768.c3664939520@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3664939520
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change introduces redundant derivations for certain packages, specifically those differing only in their `meta.mainProgram` attribute. Hydra is unnecessarily rebuilding these packages, as seen in the following files:

https://github.com/NixOS/nixpkgs/blob/83e544acc8d725edeabca472a2d7663db1fa76d0/pkgs/top-level/all-packages.nix#L3322-L3327

https://github.com/NixOS/nixpkgs/blob/83e544acc8d725edeabca472a2d7663db1fa76d0/pkgs/top-level/all-packages.nix#L8950

https://github.com/NixOS/nixpkgs/blob/83e544acc8d725edeabca472a2d7663db1fa76d0/pkgs/by-name/sb/sbom4files/package.nix#L5-L7

The problem with patterns like `sbom4files` can be fixed with pull request https://github.com/NixOS/nixpkgs/pull/471631.  However, for multi-output derivations like `libressl` and `bind`, there is currently no mechanism to set `meta` attributes specific to each output.  How can we balance the need to define `meta.mainProgram` for specific outputs with the goal of avoiding unnecessary rebuilds?
