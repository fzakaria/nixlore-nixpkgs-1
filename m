From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable-libstdcxx-time in stdcxx
Date: Thu, 18 Jan 2024 11:14:29 +0000
Message-ID: <275716.c1898280475@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716#issuecomment-1898280475
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to write a derivation for https://github.com/cpp-redis/cpp_redis and it builds fine as is:

$ cat default.nix
```nix
{ pkgs ? import <nixpkgs> {}
}: with pkgs; rec {
  src = builtins.fetchGit {
    url = "https://github.com/cpp-redis/cpp_redis";
    submodules = true;
  };
  tacopie = stdenv.mkDerivation {
    name = "tacopie";
    src = "${src}/tacopie";
    nativeBuildInputs = [ cmake ];
    env.NIX_LDFLAGS = "--no-undefined";
  };
  cpp-redis = stdenv.mkDerivation {
    name = "cpp-redis";
    inherit src;
    nativeBuildInputs = [ cmake ];
    buildInputs = [ tacopie ];
    cmakeFlags = [ "-Dtacopie_library=tacopie" ];
    env.NIX_LDFLAGS = "--no-undefined";
  };
}
```
```
$ nix-build
/nix/store/4rxy9ysy2cnssafl6xbavawr5sg2qj62-cpp-redis
/nix/store/vy13xmjjyi1rvhyc6vdc1cl64wi1kih9-tacopie
```
