From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.26.0 -> 1.27.0
Date: Mon, 26 Feb 2024 15:35:19 +0000
Message-ID: <291030.c1964436287@nixpkgs.nixlore.dev>
In-Reply-To: <291030@nixpkgs.nixlore.dev>
References: <291030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291030#issuecomment-1964436287
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passthru tests for curl are getting stuck on darwin.

```
curl-x86_64-darwin> Can't start ssh server due to lack of USER name
curl-x86_64-darwin> test 1447...OK (1235 out of 1486, remaining: 00:21, took 0.110s, duration: 01:46)
curl-x86_64-darwin> Couldn't create tcp server socket: IO::Socket::INET: Operation not permitted
curl-x86_64-darwin> make[1]: *** [Makefile:840: quiet-test] Error 1
curl-x86_64-darwin> make[1]: Leaving directory '/private/tmp/nix-build-curl-8.6.0.drv-0/curl-8.6.0/tests'
curl-x86_64-darwin> make: *** [Makefile:1716: test] Error 2
```

```
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> test 1447...OK (1235 out of 1486, remaining: 00:19, took 0.125s, duration: 01:37)
curl-aarch64-darwin> Couldn't create tcp server socket: IO::Socket::INET: Operation not permitted
curl-aarch64-darwin> make[1]: *** [Makefile:840: quiet-test] Error 1
curl-aarch64-darwin> make[1]: Leaving directory '/private/tmp/nix-build-curl-8.6.0.drv-1/curl-8.6.0/tests'
curl-aarch64-darwin> make: *** [Makefile:1716: test] Error 2
```

Edit: But I see the same on master, so probably not a problem.
