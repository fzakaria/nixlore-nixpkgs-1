From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy `stdenv.mkDerivation`
Date: Sat, 10 Sep 2022 20:06:09 +0000
Message-ID: <295044.c1988794946@nixpkgs.nixlore.dev>
In-Reply-To: <295044@nixpkgs.nixlore.dev>
References: <295044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295044#issuecomment-1988794946
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possible example module. I use Autoconf style `: "${FOO:=foo}";` declarations out of habit; but in the case of `PATCH_SHEBANGS` I do actually use it to conditionally use a standalone `patch-shebangs.sh` script.

Adding `JQ = "${pkgs.jq}/bin/jq";` to a derivation satisfies these references with absolute paths. If undeclared they use the raw tool name.

https://github.com/aameen-tulip/at-node-nix/blob/main/pkgs/build-support/setup-hooks/pjs-util.sh
