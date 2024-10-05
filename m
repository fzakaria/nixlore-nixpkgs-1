From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sat, 05 Oct 2024 08:07:15 +0000
Message-ID: <345954.c2394974380@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#issuecomment-2394974380
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, `xrootd.tests.test-runner` got broken by [this commit](https://github.com/xrootd/xrootd/commit/2ee9c9dc477b2a7bbe077e1f39ed38f931967e71):
> 
> ```
> otd-run-tests-5.7.1.drv^*'
> Testing XrdClTests
> Doing test UtilsTest
> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 7: /nix/store/x73w3rs3n9lalgbrx3ar3kfs78rqc61x-xrootd-5.7.1-bin/bin/test-runner: No such file or directory
> ```
> 
> The `$out` folder does not have the `test-runner` binary.

I made some commits that removed the test-runner-related Nix expressions. You can cherry-pick them into this pull request.

https://github.com/GaetanLepage/nixpkgs/compare/xrootd...ShamrockLee:xrootd-remove-test-runner

The `doCheck = false` setting reflects the status quo. Enabling it would be good, but the work might not be trivial.
