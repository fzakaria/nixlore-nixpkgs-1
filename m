From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: fix build when doCheck = false
Date: Thu, 11 Jan 2024 07:30:37 +0000
Message-ID: <275867.c1886453968@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867#issuecomment-1886453968
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, this should work but I am still not sure why we would want this.

There are at least two good reasons:

1. `xdg-desktop-portal`'s tests are unreliable (search for "timeout" inside the `tests/` directory and you will find dozens of matches).
 
Any test with a timeout is *guaranteed* to fail if the build machine's load is high enough (which is what happened in my case) or if the machine is slow enough (e.g. when running under an emulator for a different architecture).

Such test failures have nothing to do with the code that is being tested, the problem is in the tests themselves.

2. Cross-compilation disables `doCheck`.
