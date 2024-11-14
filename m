From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 21:31:09 +0000
Message-ID: <355723.c2477449819@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2477449819
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR itself doesn't fix fcitx5-mozc build (buildBazelBackage with bazel=bazel-7), I don't yet fully understand the patch used there to update it.

Found a little more background on the markers hack here https://github.com/NixOS/nixpkgs/pull/65374

It seems that removing a section of failing patch + some more changes may work for fcitx5-mozc as in https://github.com/boltzmannrain/nixpkgs/commit/14d715d10896051c42359923f5e0d930e112dbce#diff-fd4e3dd34e0c6b6d8da7ac1dc25530696d40844760fd3aebf103e2444c55c6a8R163

But I don't know if that change to buildBazelPackage setup works for other packages, maybe for bazel 5/6 we should keep existing behavior of removing markers to be on the safe side (building tensorflow might be a good test)

Additionally if we decide to change buildBazelPackage behavior it probably makes sense to invalidate fixed output derivations, similarly how they get invalidated on bazel version changes in 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-bazel-package/default.nix#L219
