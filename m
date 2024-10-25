From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update py3dns
Date: Fri, 25 Oct 2024 18:05:53 +0000
Message-ID: <351242.c2438494804@nixpkgs.nixlore.dev>
In-Reply-To: <351242@nixpkgs.nixlore.dev>
References: <351242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351242#issuecomment-2438494804
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with (apart from nixpkgs-review)

```
$ NIX_PATH=nixpkgs=/tmp/nixpkgs/ nix-shell -p 'python312.withPackages (p: [ p.py3dns ])' --command python3.12
install: cannot remove '/tmp/env-vars': Operation not permitted
Python 3.12.6 (main, Sep  6 2024, 19:03:47) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from DNS import ParseResolvConf, Request
>>> ParseResolvConf()
>>> Request(qtype='A').req("nixos.org").answers
[{'name': 'nixos.org', 'type': 1, 'class': 1, 'ttl': 20, 'rdlength': 4, 'typename': 'A', 'classstr': 'IN', 'data': '3.72.140.173'}, {'name': 'nixos.org', 'type': 1, 'class': 1, 'ttl': 20, 'rdlength': 4, 'typename': 'A', 'classstr': 'IN', 'data': '52.58.254.253'}]
```
