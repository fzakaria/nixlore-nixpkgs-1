From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_lnd_0.18.0_=E2=86=92_0.18.2?=
Date: Sun, 21 Jul 2024 23:54:59 +0000
Message-ID: <329019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329019
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: lnd
- Latest released version: 0.18.2
- Current version on the unstable channel:0.18.0
- Current version on the stable/release channel: 0.17.5-beta

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@cypherpunk2140 @prusnak I would love to learn how to update a package like this. I will try to figure it out, but here's where I am at so far:

I tried changing the version and updated the hashes using sha256sum command. I got incorrect hash errors and running the compiled binary showed that it was still building 0.18.0! Complete and total failure.
```
nix-shell -p $(nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}') --run "./result/bin/lnd --version"
...
       error: invalid SRI hash '131ngxxj2q0wr0lipd1n1s8mzj86r8z830g4rmb7822dzvaa8nnv'
lnd version 0.18.0-beta commit=
```
Here's `default.nix`:
```
{ buildGoModule
, fetchFromGitHub
, lib
, go
, tags ? [ "autopilotrpc" "signrpc" "walletrpc" "chainrpc" "invoicesrpc" "watchtowerrpc" "routerrpc" "monitoring" "kvdb_postgres" "kvdb_etcd" ]
}:

buildGoModule rec {
  pname = "lnd";
  version = "0.18.2-beta";

  src = fetchFromGitHub {
    owner = "lightningnetwork";
    repo = "lnd";
    rev = "v${version}";
    hash = "sha256-131ngxxj2q0wr0lipd1n1s8mzj86r8z830g4rmb7822dzvaa8nnv";
  };

  vendorHash = "sha256-1ismmnly60b3d0zyk7qpdbbk6zwc2jr8q5vlj1m6lxg9d28iyg6b";

  subPackages = [ "cmd/lncli" "cmd/lnd" ];

  inherit tags;

  meta = with lib; {
    description = "Lightning Network Daemon";
    homepage = "https://github.com/lightningnetwork/lnd";
    license = licenses.mit;
    maintainers = with maintainers; [ cypherpunk2140 prusnak ];
  };
}
```
-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329019
