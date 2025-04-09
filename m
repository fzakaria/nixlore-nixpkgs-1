From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 20:00:13 +0000
Message-ID: <397240.c2790857536@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2790857536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I tested ghostscript support:
```bash
nix-shell -I nixpkgs=. -p "python3.withPackages (ps: with ps; [ matplotlib ])" --run "python3 -c 'from matplotlib.backends.backend_ps import gs_distill; gs_distill(\"foobar\")'"
```
fails on both master and this branch while
```bash
nix-shell -I nixpkgs=. -p "python3.withPackages (ps: with ps; [ matplotlib ])" -p ghostscript --run "python3 -c 'from matplotlib.backends.backend_ps import gs_distill; gs_distill(\"foobar\")'"
```
succeeds on both.

This is how I tested a Tk-based backend:
```bash
nix-shell -I nixpkgs=. -p "python3.withPackages (ps: with ps; [ matplotlib ])" --run "python3 -c 'import matplotlib.backends.backend_tkagg'"
```
succeeds on both master and this branch while it fails if the tkinter dependency is removed.
