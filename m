From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 14 Dec 2025 12:20:22 +0000
Message-ID: <385143.c3650857823@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-3650857823
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at what the code does a bit more now and have a question for my understanding: Shouldn't this kind of thing be easily possible with your favorite dependency manager (flakes, npins, whatever) and some update tooling (for example https://github.com/Mic92/update-flake-inputs/)?

You can then just have two different references to nixpkgs and update them separately. Pull the desynced packages from one instance, the remaining system from the other. You can advance the latter more quickly than the former - auto-updates, built in CI and automatically merged, will just do that for you.

What am I missing that requires this to be a built-in feature in NixOS?
