From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocblas times out on hydra
Date: Mon, 08 Apr 2024 10:11:15 +0000
Message-ID: <301937.c2042364650@nixpkgs.nixlore.dev>
In-Reply-To: <301937@nixpkgs.nixlore.dev>
References: <301937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301937#issuecomment-2042364650
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is quite flaky recently, yes. Sometimes it fails, sometimes it succeeds:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rocmPackages.rocblas.x86_64-linux/all
When I looked last week I think I saw more timeouts than now.

My guess is that it times out because `composable_kernel` is not cached, and that this issue will go away once https://github.com/NixOS/nixpkgs/pull/299589 is merged.
