From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:49:14 +0000
Message-ID: <396271.c2780656578@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780656578
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mac support doesn't matter for now as far as this PR is concerned. You are doing great!

Anyhow, I found a way to improve the way the DEB gets fetched:

[The AUR](https://aur.archlinux.org/cgit/aur.git/commit/PKGBUILD?h=freedownloadmanager&id=f61bc6780f0d402fac1bfd672d7955d3268bc2bd) used to refer to `debrepo.freedownloadmanager.org`, which [still works, we even get an ngnix index this time!](http://debrepo.freedownloadmanager.org/pool/main/f/freedownloadmanager/).

So with `version = "6.26.1.6177"` (the hash is exactly the same, I checked) we could do:

```nix
src = fetchurl {
  url = "http://debrepo.freedownloadmanager.org/pool/main/f/${pname}/${pname}_${version}_amd64.deb";
  hash = "sha256-yjyRB/4vnVXB8ZmicZxsrENCCUtp7bRR0YY5x0JtmTg=";
};
```
