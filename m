From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 15 Aug 2024 13:01:05 +0000
Message-ID: <281331.c2291225683@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#issuecomment-2291225683
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of updates:

1. As has been noted in several issues https://github.com/NixOS/nixpkgs/issues/24525 https://github.com/NixOS/nixpkgs/issues/60260 https://github.com/NixOS/nixpkgs/issues/150841, argv0 doesn't get passed on properly to python scripts.

   Assuming the new driver executable is at argv0 does not work. It will have to be passed in explicitly, unless we want to assume `result/bin/nixos-test-driver` which feels like mixing layers of abstraction. Though admittedly, more convenient and would work in most cases.

2. Python `globals()` is... weird. Bottom line, it's not actually global variables. See [stackoverflow explanation](https://stackoverflow.com/questions/60358740/how-do-i-call-globals-from-another-imported-function-in-python). I managed to hack together the behaviour I was going for (add/remove global variables) using `inspect`. It seems like a big kludge but I couldn't think of a better way to do it.
