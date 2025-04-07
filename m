From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 09:08:33 +0000
Message-ID: <394620.c2782569552@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782569552
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha - it seems like the issue is that the rebuild does indeed get built at a different path than the original, but rather than having `.check` at the end, it's a different hash, and then all the instances of that hash get replaced with the correct hash at Nix store commit time (ala `ca-derivations`). To reproduce:

```nix
runCommand "test" { } ''
  echo $out
  echo $out > $out
'';
```

Result:

```sh
$ nix build -L .#test -o result
test> /nix/store/yw4vrk9qwhv2gbg02ri5lag9vxp7i7ar-test
$ nix build -L .#test --rebuild -o result-2
test> /nix/store/yvmbfzd2128aj50r8jnrna091xjgx2rw-test
$ cat result
/nix/store/yw4vrk9qwhv2gbg02ri5lag9vxp7i7ar-test
$ cat result-2
/nix/store/yw4vrk9qwhv2gbg02ri5lag9vxp7i7ar-test
```

So I think this actually is reproducible after all, it's just an artifact of how Nix implements `--rebuild`.
