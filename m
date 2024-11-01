From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 01 Nov 2024 06:28:38 +0000
Message-ID: <294504.c2451374422@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2451374422
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I have a very strange performance regression after this PR,

sorry cant provide sql file, but it's just a restore dump of somewhat small db ( 100Mb )

before this PR
```
time PGHOST=/tmp psql foo < dump.sql
real	0m1.876s
user	0m0.024s
sys	0m0.070s
```
after this PR
```
time PGHOST=/tmp psql foo < dump.sql
real	0m3.000s
user	0m0.024s
sys	0m0.050s
```
so far I've bisected it to this lines
```
    __structuredAttrs = true;

    outputChecks.lib = {
      disallowedReferences = [ "out" "doc" "man" ];
    };

```
commenting those lines restores performance, no idea why.

this is for non jit version of `postgres_16`, interestingly `postgres_16_jit` performs same as prior to this PR `postgres_16`, but i looked into closure, there is no llvm or anything and `SELECT pg_jit_available() ;  returns false`

thoughts ? it would be good if someone else can verify this regression
