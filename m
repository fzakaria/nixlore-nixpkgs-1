From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Sat, 28 Jun 2025 09:52:37 +0000
Message-ID: <420469.c3015151716@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3015151716
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a failure on `openssh.tests.openssh` now that I didn't on master:

```
ok try ciphers
run test yes-head.sh ...
ok yes pipe head
run test login-timeout.sh ...
ok connect after login grace timeout
run test agent.sh ...
agent fwd failed (exit code 255)
failed simple agent test
make[1]: *** [Makefile:255: t-exec] Error 1
make[1]: Leaving directory '/build/openssh-10.0p1/regress'
make: *** [Makefile:787: t-exec] Error 2
```

I'm not sure the libredirect hook works as intended here since it's needed in a config file, you may have to just concatenate the script together if `(!stdenv.buildPlatform.isStatic)`.
