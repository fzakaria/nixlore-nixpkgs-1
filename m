From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bear: 3.1.3 -> 3.1.5
Date: Fri, 18 Oct 2024 19:24:48 +0000
Message-ID: <349267.rc1806934244@nixpkgs.nixlore.dev>
In-Reply-To: <349267.rc1806869148@nixpkgs.nixlore.dev>
References: <349267@nixpkgs.nixlore.dev> <349267.rc1806869148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349267#discussion_r1806934244
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bear/fix-functional-tests.patch b/pkgs/development/tools/build-managers/bear/fix-functional-tests.patch

This patch really did two things:

1. Hardcoded `True` in is_preload_disabled for darwin, which upstream has already done in https://github.com/rizsotto/Bear/commit/8bf9f76cb67497cfe745e2065d3e419e7edbc08c
2. Passing NIX_* related variables into the lit environment, but it doesn't seem to be doing anything. The tests I had to disable are failing either way regardless of this change.
