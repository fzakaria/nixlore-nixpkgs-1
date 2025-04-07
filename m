From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 09:12:13 +0000
Message-ID: <394620.c2782605401@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782605401
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Liamolucko/nix-config with this added into `overlay.nix`:
```nix
  test = final.runCommand "test" { } ''
    echo $out
    echo $out > $out
  '';
```
Edit: obviously you don't actually need to be in a flake, this works:
```nix
# test.nix
{
  pkgs ? import <nixpkgs> { },
}:
pkgs.runCommand "test" { } ''
  echo $out
  echo $out > $out
''
```
```sh
$ nix build -L -f test.nix -o result
test> /nix/store/0ml2f8r1nw08hb66m1bcw6if867lypin-test
$ nix build -L -f test.nix --rebuild -o result-2
test> /nix/store/pfdcgv8rykq9rzfy3w903vdf16dbg9bx-test
$ cat result
/nix/store/0ml2f8r1nw08hb66m1bcw6if867lypin-test
$ cat result-2
/nix/store/0ml2f8r1nw08hb66m1bcw6if867lypin-test
```
