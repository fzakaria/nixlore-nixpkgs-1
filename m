From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] forgejo: 9.0.3 -> 10.0.0
Date: Sat, 18 Jan 2025 18:54:51 +0000
Message-ID: <374849.c2599840292@nixpkgs.nixlore.dev>
In-Reply-To: <374849@nixpkgs.nixlore.dev>
References: <374849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374849#issuecomment-2599840292
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on why this major version bump is acceptable to backport for those that may just randomly stumble upon this and are wondering:

We provide `pkgs.forgejo` and `pkgs.forgejo-lts`.
The `nixos/forgejo` module defaults to `pkgs.forgejo-lts` and users have to explicitly opt-into the non-LTS version.

So we build on that fact and make `pkgs.forgejo` an unstable moving target on stable releases instead of marking it as EOL whenever the time comes as that would leave users in the dust.

This is very similar to `pkgs.incus` and `pkgs.incus-lts` as far as I can tell.
