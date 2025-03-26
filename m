From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 26 Mar 2025 13:04:01 +0000
Message-ID: <386060.c2754332953@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2754332953
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the previous state dir fix is incorrect, and breaks `all` when AA is enabled. I have reverted that part, and confirmed that both `nix-build -A nixosTests.incus-lts.all` and `nix-build -A nixosTests.incus.all` can complete successfully when AA is enabled in the test.

I have now adjusted the AA test to include all test cases, and kept the old `all` test to be without AA, so we can easily check if a failure is caused by AA itself.
