From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix_2_3 fails in test tests/add.sh sometimes
Date: Mon, 11 Mar 2024 08:29:31 +0000
Message-ID: <294433.c1987864899@nixpkgs.nixlore.dev>
In-Reply-To: <294433@nixpkgs.nixlore.dev>
References: <294433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294433#issuecomment-1987864899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my suspicion is that the tests are run in parallel and there is some test that writes to the file that add.sh is using.

```console
$   grep dummy **/*(.)
add.sh:path1=$(nix-store --add ./dummy)
add.sh:path2=$(nix-store --add-fixed sha256 --recursive ./dummy)
add.sh:path3=$(nix-store --add-fixed sha256 ./dummy)
add.sh:path4=$(nix-store --add-fixed sha1 --recursive ./dummy)
add.sh:hash2=$(nix-hash --type sha256 --base32 ./dummy)
check.nix:    url = "file://" + toString ./dummy;
check.sh:echo -n > ./dummy
check.sh:echo 'Hello World' > ./dummy
fixed.builder2.sh:echo dummy: $dummy
fixed.builder2.sh:if test -n "$dummy"; then sleep 2; fi
fixed.nix:  f2 = dummy: builder: mode: algo: hash: mkDerivation {
fixed.nix:    inherit dummy;
hash-check.nix:    args = ["-e" "-x" ./dummy];
hash-check.nix:    args = ["-e" "-x" ./dummy];
hash-check.nix:    args = ["-e" "-x" (./dummy  + "/FOOBAR/../.")];
init.sh:echo 'Hello World' > ./dummy
lang/eval-okay-eq-derivations.nix:  drvA3 = derivation { name = "a"; builder = "/foo"; system = "i686-linux"; } // { dummy = 1; };
user-envs.nix:# Some dummy arguments...
```

so perhaps `check.sh` is writing to dummy while `add.sh` is running.

i tried to enter the builder using `nix-shell ../../src/nix.4 -A nix_2_3 --pure` then running `genericBuild` but it fails to build.
