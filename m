From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Mon, 22 Sep 2025 14:11:48 +0000
Message-ID: <394838.c3319287038@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-3319287038
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing use-case:

```nix
{ buildPythonPackage, pythonPackages, foobar, ... }:
let
  foobar' = foobar.override { python3Packages = pythonPackages; }
in
```

where `foobar` comes e.g. form the top-level https://github.com/NixOS/nixpkgs/pull/441728/files#r2368587717.


With the fixpoint hidden, the best one can do is break splicing by referencing the implementation detail `python3.pkgs`. One can't use the absolute `pkgs.python3Packages` path either, because `python31{2,3}Packages`
