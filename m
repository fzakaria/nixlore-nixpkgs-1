From: "evolutics" <evolutics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier-plugin-sql-cst: init at 0.11.3
Date: Sun, 25 Feb 2024 10:19:21 +0000
Message-ID: <287825.c1962884268@nixpkgs.nixlore.dev>
In-Reply-To: <287825@nixpkgs.nixlore.dev>
References: <287825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287825#issuecomment-1962884268
X-GitHub-Login: evolutics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda: Thank you for the hint, I've tried migrating it to use `fetchYarnDeps`.

However, when building I'm stuck with errors of the form

>  Couldn't find any versions for "…" that matches "…" in our cache (possible versions are "").

It's as if the Yarn dependencies are not available.

Details:
```
$  nix-build -A prettier-plugin-sql-cst
these 2 derivations will be built:
  /nix/store/h5rfhh4wsymflv70w4kcvrcqzbilj28v-prettier-plugin-sql-cst-modules-0.11.4.drv
  /nix/store/0xcfnxksfk53anzsg93yp2z09d9ilml1-prettier-plugin-sql-cst-0.11.4.drv
building '/nix/store/h5rfhh4wsymflv70w4kcvrcqzbilj28v-prettier-plugin-sql-cst-modules-0.11.4.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
yarn config v1.22.19
success Set "yarn-offline-mirror" to "/nix/store/ym1y7iwhprn9p3yclfh5h3772vyq71fn-offline".
Done in 0.03s.
yarn install v1.22.19
[1/4] Resolving packages...
error Couldn't find any versions for "prettier" that matches "^3.0.3" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
Error: Couldn't find any versions for "sql-parser-cst" that matches "^0.27.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "@types/jest" that matches "^29.2.5" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "chalk" that matches "^4.1.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "dedent-js" that matches "^1.0.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "jest" that matches "^29.7.0" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "ts-jest" that matches "^29.1.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "ts-node" that matches "^10.9.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "typescript" that matches "^4.9.4" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
error: builder for '/nix/store/h5rfhh4wsymflv70w4kcvrcqzbilj28v-prettier-plugin-sql-cst-modules-0.11.4.drv' failed with exit code 1;
       last 10 log lines:
       >     at Generator.next (<anonymous>)
       >     at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
       >     at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
       > Error: Couldn't find any versions for "typescript" that matches "^4.9.4" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
       >     at MessageError.ExtendableBuiltin (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
       >     at new MessageError (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
       >     at NpmResolver.<anonymous> (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
       >     at Generator.next (<anonymous>)
       >     at step (/nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
       >     at /nix/store/s5lkaji89kp00dxi6qj782a2hdb5p6lp-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
       For full logs, run 'nix-store -l /nix/store/h5rfhh4wsymflv70w4kcvrcqzbilj28v-prettier-plugin-sql-cst-modules-0.11.4.drv'.
error: 1 dependencies of derivation '/nix/store/0xcfnxksfk53anzsg93yp2z09d9ilml1-prettier-plugin-sql-cst-0.11.4.drv' failed to build
```
