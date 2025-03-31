From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Mon, 31 Mar 2025 19:58:46 +0000
Message-ID: <393135.c2767261932@nixpkgs.nixlore.dev>
In-Reply-To: <393135@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#issuecomment-2767261932
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmh, it looks like the more canonical way would be to squash most packaging code to `pkgs/development/python-modues`, and replace `pkgs/development/tools/rdbtools/default.nix` with a small `toPythonApplication` stub in `pkgs/by-name`.
> 
> I'll update this PR accordingly.

Yes, when a python package is both a "library" and an application/executable, this is what we tend to do.

The `package.nix` can be a one-liner:
```nix
{ python3Packages }: with python3Packages; toPythonApplication foo
```
