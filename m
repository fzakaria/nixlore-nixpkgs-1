From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_5: remove failing patch
Date: Thu, 28 Mar 2024 23:09:15 +0000
Message-ID: <299861.c2026293853@nixpkgs.nixlore.dev>
In-Reply-To: <299861@nixpkgs.nixlore.dev>
References: <299861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299861#issuecomment-2026293853
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #299212. But also, Django 5.0.3 is cached on cache.nixos.org, so it did build at the time I merged the PR.

```
$ git log --oneline pkgs/development/python-modules/django/5.nix
[...]
a4c561970fa9 python312Packages.django_5: 5.0.2 -> 5.0.3
$ git checkout a4c561970fa9
$ nix-build -A python311Packages.django_5
[...]
copying path '/nix/store/li22yckwxslwx7agk1pkrn5563lbi6x4-python3.11-Django-5.0.3' from 'https://cache.nixos.org'
/nix/store/li22yckwxslwx7agk1pkrn5563lbi6x4-python3.11-Django-5.0.3
```
