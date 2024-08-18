From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Sun, 18 Aug 2024 12:09:17 +0000
Message-ID: <335016.c2295238837@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2295238837
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error message from above when using (?GNU) install from nix and a different one from (?BSD) install:

EDIT: And yes, the file is not created in either case.
```console
$ type -a install
install is /etc/profiles/per-user/n8henrie/bin/install
install is /run/current-system/sw/bin/install
install is /usr/bin/install
$
$ install -m 0600 <(export) /tmp/foo.install
install: skipping file '/dev/fd/63', as it was replaced while being copied
$
$ /usr/bin/install -m 0600 <(export) /tmp/foo.install
install: /dev/fd/63: Inappropriate file type or format
```
