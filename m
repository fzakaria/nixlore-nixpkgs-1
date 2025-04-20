From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: improve error reporting and assertions
Date: Sun, 20 Apr 2025 13:32:51 +0000
Message-ID: <390996.c2817172047@nixpkgs.nixlore.dev>
In-Reply-To: <390996@nixpkgs.nixlore.dev>
References: <390996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390996#issuecomment-2817172047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Regarding the Darwin failures: https://github.com/NixOS/nixpkgs/pull/390996/checks?check_run_id=40837905334
I don't know the state of the Darwin fixes for the test driver, but this looks unrelated?

Regarding aarch64-linux: https://logs.ofborg.org/?key=nixos%2Fnixpkgs.390996&attempt_id=307c4594-4911-4c81-973c-c582172f2ad3
E.g. `client1` from the networkd/macvlan test complains from early on about the backdoor being not available while waiting for the VM to finish booting. GIven the amount of tests failing because of that on aarch64-linux and the fact that I cannot reproduce, I'm tempted to consider this a transient problem (probably caused by too many tests running at the same time on a builder?).

wdyt?
