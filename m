From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Thu, 23 Jan 2025 13:27:39 +0000
Message-ID: <376060.c2609808780@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2609808780
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Python packages, especially scientific ones, have expensive tests.
Their compilation time is also usually expensive because they are written in C++, Rust, etc.
Therefore, such packages already separate their tests into `passthru.tests`, even if `separateChecks` is not implemented.

> I doubt guarding the flags this way would be as effective as intended, as neither checkPhase (installCheckPhase) nor checkInputs (installCheckInputs) are guarded.

In python packages, `checkPhase` is provided by `pytestCheckHook` in most cases, so it is unlikely to be changed.
While `nativeCheckInputs` may be worth blocking, I think we already block the attributes we most often change to make tests green.

However, I do not intend to prevent our ideals with these hacks, so I believe we could remove it if necessary.
