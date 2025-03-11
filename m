From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Tue, 11 Mar 2025 12:59:32 +0000
Message-ID: <385549.c2714127945@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2714127945
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on second thought, would probably be better still, if we could derive this information from stdenv.hostPlatform.avx512Support?

I think the problem here isn't how we detect avx512 support.  Rather, the problem is that the hydra hosts are different from some users' computers.  As in, accurately detecting through nix that the hydra hosts support avx512 doesn't actually do anything for the users who can't run the resulting binaries.

(I'm assuming in the above that there's no mechanism through which the nix on my laptop will know not to pull the cached binary from hydra if the value for `stdenv.hostPlatform.avx512Support` differs between my laptop and hydra.)
