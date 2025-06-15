From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Sun, 15 Jun 2025 01:01:06 +0000
Message-ID: <414036.r2928918647@nixpkgs.nixlore.dev>
In-Reply-To: <414036@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#pullrequestreview-2928918647
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

looks like the cross-compiled `atf` holds a reference to the non-cross compiled `bash`:

```sh
$ nix-build -A pkgsCross.aarch64-multiplatform.atf
$ nix-tree ./result
```
shows a dependency on /nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37  (bash built for the build machine). specifically, it shows up in `$out/bin/atf-sh` and `$out/libexec/atf-check`.

you'll need to figure out how to get atf to use the cross-compiled bash in those places. maybe as simple as setting `strictDeps = true;` and adding `buildInputs = [ bash ]`.
