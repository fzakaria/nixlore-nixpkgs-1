From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jsonschema: 4.19.0 -> 4.20.0, python3Packages.regress: init at 0.4.2, check-jsonschema: 0.25.0 -> 0.27.1
Date: Tue, 12 Dec 2023 03:39:02 +0000
Message-ID: <269426.c1851248998@nixpkgs.nixlore.dev>
In-Reply-To: <269426@nixpkgs.nixlore.dev>
References: <269426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269426#issuecomment-1851248998
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a crash on nixos-unstable (check-jsonschema 0.25.0):
```
❯ check-jsonschema --builtin-schema=vendor.github-workflows .github/workflows/*.yml
Error: Unexpected Error building schema validator
TypeError: create.<locals>.Validator.__init__() got an unexpected keyword argument 'registry'
  in "/nix/store/asxk29a77cf1d7kf3pi2arsci81kfi9v-check-jsonschema-0.25.0/lib/python3.11/site-packages/check_jsonschema/checker.py", line 53
  >>> return self._schema_loader.get_validator(
```
I'm going to see if that's fixed by upgrading to 0.27.1.

**Update:** ~matthiasbeyer:update-check-jsonschema does _not_ fix the issue. Upgrading regress to 0.4.5 and check-jsonschema to 0.27.3 also does not fix it. Presumably it still exists upstream; I've [reported](https://github.com/python-jsonschema/check-jsonschema/issues/367) it there.~ Please ignore, I was confused about which version I was running.

I've bumped regress and check-jsonschema to their latest versions, rebased onto `staging`, and created a [new PR](https://github.com/NixOS/nixpkgs/pull/273831).
