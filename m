From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add sphinx immaterial theme at version 12.2
Date: Sun, 29 Sep 2024 12:01:24 +0000
Message-ID: <332047.r2335832568@nixpkgs.nixlore.dev>
In-Reply-To: <332047@nixpkgs.nixlore.dev>
References: <332047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332047#pullrequestreview-2335832568
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! After including the package in `python-packages.nix` I could get it to work, and create a Sphinx project.

What kind of tests did you do before submitting the PR?

In my case, after the modification, I did this to test the package:

```bash
# From the nixpkgs main directory
nix repl .
nix-repl> :u python3.withPackages (p: [p.sphinx p.sphinx-immaterial])
# Opens a shell with sphinx and the immaterial extension installed
sphinx-quickstart
# ...

# ...Configure the extension in 'conf.py'

make html
```
