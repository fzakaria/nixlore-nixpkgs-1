From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry_4: 4.8.1 -> 4.9.1
Date: Mon, 21 Apr 2025 18:44:29 +0000
Message-ID: <399489.r2781996926@nixpkgs.nixlore.dev>
In-Reply-To: <399489@nixpkgs.nixlore.dev>
References: <399489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399489#pullrequestreview-2781996926
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good. Tested with following commands on `aarch64-darwin`:

```console
$ cd /tmp
$ nix-build -A yarn-berry_4 https://github.com/r-ryantm/nixpkgs/archive/cb29188a9ecafb2ca054833fbe07101ddcbb47ad.tar.gz
/nix/store/y39hy99i2h4iqvm2r6p9m1aw2jxi32sw-yarn-berry-4.9.1
$ mkdir test-package
$ cd test-package
$ ../result/bin/yarn -v
4.9.1
$ ../result/bin/yarn init
➤ YN0000: · Yarn 4.9.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 0s 39ms
$ ../result/bin/yarn add express
➤ YN0000: · Yarn 4.9.1
➤ YN0000: ┌ Resolution step
➤ YN0085: │ + express@npm:5.1.0, accepts@npm:2.0.0, body-parser@npm:2.2.0, bytes@npm:3.1.2, call-bind-apply-helpers@npm:1.0.2, and 61 more.
➤ YN0000: └ Completed in 0s 256ms
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 0s 313ms
$ ../result/bin/yarn node -p "require('express/package.json').version"
5.1.0
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
