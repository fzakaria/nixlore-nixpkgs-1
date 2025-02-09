From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Sun, 09 Feb 2025 22:52:56 +0000
Message-ID: <374977.c2646637438@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2646637438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to package `litestar` as a python package and then added as a top-level package by creating `pkgs/by-name/li/litestar/package.nix` containing:
```nix
{ python3Packages }: with python3Packages; toPythonApplication litestar
```
