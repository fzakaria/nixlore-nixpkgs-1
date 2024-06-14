From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.tests.nix-pythonprefix-mypy: Avoid unnecessary rebuilds
Date: Fri, 14 Jun 2024 20:07:20 +0000
Message-ID: <319888.r2119184837@nixpkgs.nixlore.dev>
In-Reply-To: <319888@nixpkgs.nixlore.dev>
References: <319888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319888#pullrequestreview-2119184837
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ diff -r -u4 /nix/store/gq6b77q97cpsbxs8rx070wfl533s4lpw-typeddep /nix/store/rsbc8gc512fmsamc8n383x97ixf0sics-source
Only in /nix/store/gq6b77q97cpsbxs8rx070wfl533s4lpw-typeddep: default.nix
```

I had to build this specific derivation with this command, btw:
```
nix-build --expr 'let p = import ./. { }; in p.python3.pkgs.callPackage pkgs/development/interpreters/python/tests/test_nix_pythonprefix/typeddep/default.nix { }'
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
