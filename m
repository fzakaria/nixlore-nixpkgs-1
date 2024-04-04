From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2022.3.0 -> 2023.3.0
Date: Thu, 04 Apr 2024 07:45:16 +0000
Message-ID: <267171.c2036426153@nixpkgs.nixlore.dev>
In-Reply-To: <267171@nixpkgs.nixlore.dev>
References: <267171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267171#issuecomment-2036426153
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ nix-build --no-out-link -E 'let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./default.nix {}'
```
is not the right way of building packages in PRs. Assuming you're in the root of the cloned git repo of nixpkgs, the command to use is:
```sh
$ nix-build -A opentrack
```
or the equivalent with flakes:
```sh
$ nix build '.#opentrack'
```
