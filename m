From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 11:12:44 +0000
Message-ID: <315095.c2134956948@nixpkgs.nixlore.dev>
In-Reply-To: <315095@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#issuecomment-2134956948
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

I've added it to passthru tests, and also made it so that it runs only the specific postgres version.

i.e. the following works for me now:

```
$ nix-build . -A pkgs.postgresql_16.pkgs.wal2json.passthru.tests.wal2json
/nix/store/vm8qmafiigqgi2bwibr8bicggnzzrm7h-vm-test-run-postgresql-wal2json-postgresql
$ nix-build . -A nixosTests.postgresql-wal2json
/nix/store/kfm1axvmm6ry13j32a8pqvbvw6b4nzjm-vm-test-run-postgresql-wal2json-postgresql_12
....
/nix/store/9c39cz802b5k1knkbxs5d2ggnw0lvlkn-vm-test-run-postgresql-wal2json-postgresql_16_jit
```
