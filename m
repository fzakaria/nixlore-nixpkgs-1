From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 23:29:55 +0000
Message-ID: <326368.c2264201760@nixpkgs.nixlore.dev>
In-Reply-To: <326368@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#issuecomment-2264201760
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/cb2c3045-23f7-48d7-a599-0172c7fc8331)

Is this package building for you?

Failing at:
> nix build .#python312Packages.python-zbar

To fix it, I suggest you remove from:

> pkgs/development/python-modules/python-zbar/default.nix

The lines:
```
  # distutils usage in setup.py
  disabled = pythonAtLeast "3.12";
```
Then, it builds fine.

This also means an extra commit:
- `python312Packages.python-zbar: fix build`
