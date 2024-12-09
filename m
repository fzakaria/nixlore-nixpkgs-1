From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix wrong path in the config file
Date: Mon, 09 Dec 2024 15:18:11 +0000
Message-ID: <363599.c2528312502@nixpkgs.nixlore.dev>
In-Reply-To: <363599@nixpkgs.nixlore.dev>
References: <363599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363599#issuecomment-2528312502
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, sorry, I broke this in [42d69ab](https://github.com/NixOS/nixpkgs/commit/42d69ab59a80edf0c79b112f7a9b6dd86858c2cd).
> 
> Any idea why `passthru.tests.smoke-test = nixosTests.github-runner` doesn't catch this?

Well, strangely enough, the action runner actually works, it just prints out a bunch of errors in the logs. I didn't investigate much further, maybe there is some fallback or such?

In any case, the test also doesn't get far enough, it seems that it only tests the very first part of the interaction between the runner and a fake github server, and then the runner crashes in the VM because the fake server does not implement the full github api.
