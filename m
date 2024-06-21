From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: run JS test suite as part of the checks
Date: Fri, 21 Jun 2024 08:25:30 +0000
Message-ID: <313982.c2182261615@nixpkgs.nixlore.dev>
In-Reply-To: <313982@nixpkgs.nixlore.dev>
References: <313982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2182261615
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Asked about backporting the nodejs-side fix: [nodejs/node#53373 (comment)](https://github.com/nodejs/node/pull/53373#issuecomment-2181240666)

I cherry-picked that commit to the 20.x update PR

> Update, I don't think these are actually flaky, but failing maybe for OpenSSL-related reasons?

It's different from the failure reported in https://github.com/NixOS/nixpkgs/pull/313982#issuecomment-2176315033:

         not ok 5 - appends positional arguments
          ---
          duration_ms: 16.503608
          location: '/build/node-v22.2.0/test/parallel/test-node-run.js:57:3'
          failureType: 'testCodeFailure'
          error: |-
            The input did not match the regular expression /Arguments: '--help "hello world test" A B C'/. Input:
            
            ''
            
          code: 'ERR_ASSERTION'
          name: 'AssertionError'

I tried running that test 999 times on my machine for a stress test on the latest `main` branch of nodejs/node, and got no failures, so either it's a very rare flake, either it was already fixed.



> I'd expect tests that aren't marked as flaky... not to be flaky 🙃

It's certainly not an unreasonable expectation :) however it's inevitable there are some flaky tests that are going to slip through, and I guess the question is "are we fine with those flakes affecting us (Nix)?"

> we don't want to have to restart drv builds every time the tests fail

That's precisely why I'm suggesting we retry the failing tests to not fail the build if it hits a flaky test (that is, a test flaky in practice even though not marked as flaky for whatever reason).
