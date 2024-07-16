From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix self-inclusive test src
Date: Tue, 16 Jul 2024 16:42:59 +0000
Message-ID: <323634.r2180791474@nixpkgs.nixlore.dev>
In-Reply-To: <323634@nixpkgs.nixlore.dev>
References: <323634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323634#pullrequestreview-2180791474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like the `-seq` tests do work:

```
$ nix-build -A mkl.tests.pkg-config-dynamic-seq -A mkl.tests.pkg-config-static-seq --arg config '{ allowUnfree = true; }'
/nix/store/9jpvkkgrs01sbpywrkrkx5nxmrmkhjg6-mkl-test-2023.1.0.46342
/nix/store/h4z3c20pfh956w1rvdsvq6cspih5fq69-mkl-test-2023.1.0.46342
```

Thanks, looking good to me!

Note that for a non-test derivation it would be better to do this:

```nix
src = lib.fileset.toSource {
  root = ./.;
  fileset = ./test.c;
};
```

because this allows overriding/getting the source using `.src`, but that really doesn't matter here :)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
