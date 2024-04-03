From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-format-unstable build can fail on GH checks
Date: Wed, 03 Apr 2024 15:39:34 +0000
Message-ID: <301268.c2034952916@nixpkgs.nixlore.dev>
In-Reply-To: <301268@nixpkgs.nixlore.dev>
References: <301268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301268#issuecomment-2034952916
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report @a-n-n-a-l-e-e! 

@infinisil my thoughts on way(s) forward are:

1. Pin the version of `nixfmt` and enable some sort of caching to avoid rebuilds
2. Guard the workflow so it only runs on PRs which touch CUDA-related files (https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1542347789)

Is there precedent for a way to pin or cache tools used as part of CI (like Cachix)?
