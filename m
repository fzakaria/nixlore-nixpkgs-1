From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib: 1.8.21 -> 1.8.22
Date: Sun, 10 Dec 2023 17:54:03 +0000
Message-ID: <272804.c1849033951@nixpkgs.nixlore.dev>
In-Reply-To: <272804@nixpkgs.nixlore.dev>
References: <272804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272804#issuecomment-1849033951
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-review seems to pass, but when it tries to load me into the review shell i get the following error:

```
/nix/store/2h10lhfwrfj6r9icb6d0j6d4ib48phkm-check-pkg-config-tdjson: line 1: tdjson: command not found
```

This file is the result of `tests.pkg-config.defaultPkgConfigPackages.tdjson`, defined in `pkgs/top-level/pkg-config/pkg-config-data.json`, and contains:

```
tdjson	1.8.22
```

So for some reason, the nixpkgs-review shell tries to source this non-executable text file...
