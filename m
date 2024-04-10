From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Wed, 10 Apr 2024 03:45:40 +0000
Message-ID: <299680.c2046490188@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2046490188
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just did a preliminary git bisect, I believe one of the staging-next merge between 2023-10-23 and 2023-12-01 causes the problem.

Starting from https://hydra.nixos.org/job/nixpkgs/trunk/ncdu.x86_64-darwin, the 2023-10-23 (6b4e45787b7362fd20f1049e4a0ea42508a05715) build is good:

```
$ git checkout -b tmp
$ git reset --hard 6b4e45787b7362fd20f1049e4a0ea42508a05715
$ nix build -f . ncdu && nix path-info --recursive result/ | grep zig
```

The 2023-12-01 (b1cc48b95a843b539243e2baa351ecb58530910e) build is bad:

```
$ git reset --hard b1cc48b95a843b539243e2baa351ecb58530910e
$ nix build -f . ncdu && nix path-info --recursive result/ | grep zig
/nix/store/10zlsh123250ycb46qala60wqkyi5rq0-zig-0.11.0
```

Here is the preliminary git bisect log:

```
git bisect start
# status: waiting for both good and bad commits
# bad: [b1cc48b95a843b539243e2baa351ecb58530910e] Merge pull request #267578 from io12/init-framework-system
git bisect bad b1cc48b95a843b539243e2baa351ecb58530910e
# status: waiting for good commit(s), bad commit known
# good: [6b4e45787b7362fd20f1049e4a0ea42508a05715] Merge pull request #262524 from qbit/futurequeue
git bisect good 6b4e45787b7362fd20f1049e4a0ea42508a05715
# good: [a3708ce91cb36b05a57bb900f567ea6d567949bf] Merge pull request #230380 from graham33/feature/zwave-js-server_module
git bisect good a3708ce91cb36b05a57bb900f567ea6d567949bf
# skip: [363bca638cdd456ce08c1578a8584903e8b81f47] Merge staging-next into staging
git bisect skip 363bca638cdd456ce08c1578a8584903e8b81f47
# good: [725315ad7f88c8c09c2ce57ae5d7ccb6e910fc40] Merge pull request #267266 from impl/p4d-2023-1-2513900
git bisect good 725315ad7f88c8c09c2ce57ae5d7ccb6e910fc40
# bad: [db0a71076b55bd8c326190eacd63eb7810205597] Merge master into staging-next
git bisect bad db0a71076b55bd8c326190eacd63eb7810205597
```

The rest of git bisect steps are skipped because it take lots of time to rebuild (llvm, etc.) in my environment.

It's odd that I don't see anything changed to zig between 725315ad7f88c8c09c2ce57ae5d7ccb6e910fc40..db0a71076b55bd8c326190eacd63eb7810205597:

```
$ git diff --stat=999 725315ad7f88c8c09c2ce57ae5d7ccb6e910fc40..db0a71076b55bd8c326190eacd63eb7810205597 | grep zig
```
