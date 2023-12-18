From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-anymail: fix package
Date: Mon, 18 Dec 2023 19:13:28 +0000
Message-ID: <272050.c1861380885@nixpkgs.nixlore.dev>
In-Reply-To: <272050@nixpkgs.nixlore.dev>
References: <272050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272050#issuecomment-1861380885
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why this error is thrown, but it is the cause for ofborg claiming 0 rebuilds

```
[nix-shell:/dev/shm/nixpkgs-review/pr-272050]$ nom-build nixpkgs/ -A python3Packages.django-anymail
error: assertion '((pyproject != null) -> (format == null))' failed

       at /dev/shm/nixpkgs-review/pr-272050/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:110:1:

          109|
          110| assert (pyproject != null) -> (format == null);
             | ^
```
