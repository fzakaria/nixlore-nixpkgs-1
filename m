From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.django-allauth: compile `.mo` files
Date: Wed, 24 Apr 2024 14:34:47 +0000
Message-ID: <306553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306553
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Runs `compilemessages` in order to produce `.mo` binary translation files.

These files are included in the [PyPI releases of django-allauth](https://pypi.org/project/django-allauth/), but *not* in the [source repository](https://github.com/pennersr/django-allauth). This means that translations are provided if you `pip install` the package, but not when you install the package with Nix.

Other Django packages (notably, Django itself) usually do include the `.mo` files in source control, so it's not an issue there.

With this change, django-allauth translations will work out of the box for Python projects packaged using Nix.

<hr/>

*Note*: I'm not sure if `configurePhase` is the correct place to put this...

## Things done

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306553
base-commit: c4ce542c774aa505fd80d86d9d5de51349328e43
