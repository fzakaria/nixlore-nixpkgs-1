From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Sat, 02 Mar 2024 14:36:53 +0000
Message-ID: <287594.c1974812070@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1974812070
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, out of direct comparison with https://hydra.nixos.org/eval/1804335?compare=1804178&full=0#tabs-now-fail:

* `boulder` breaks with `Retries should've taken at least 4.4 seconds`. To me this seems like a textbook flaky test which also explains why it's newly failing.
* same for `duckdb-engine`: `Stopped because test was flaky` says the log.
* `haskellPackages.stm-queue` is also suspicious at least: https://hydra.nixos.org/build/249748595/log/tail

The following things are reproducible regressions on x86_64-linux and don't seem like flaky builds:
* `dolphin-emu`
* `swift`
Will look into both.

`openobserve` is still building.

Seems as if the `tzdata` problem on `aarch64-linux` is a general issue on staging. Will rebase onto a newer revision with this included and start a new eval after that.
