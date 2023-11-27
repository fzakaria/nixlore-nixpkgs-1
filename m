From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.coreutils: error targetPackages.darwin.LibsystemCross x86_64-apple-darwin
Date: Mon, 27 Nov 2023 09:50:35 +0000
Message-ID: <270375.c1827493857@nixpkgs.nixlore.dev>
In-Reply-To: <270375@nixpkgs.nixlore.dev>
References: <270375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270375#issuecomment-1827493857
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, correct, before that commit `x` and `pkgsStatic.x` would be exactly the same. After that commit it's now attempting to build packages statically. Unfortunately since that combination of packages and stdenv weren't being built before, most of them didn't build. We've got `pkgsStatic.nix` building, although that was on `aarch64`. `x86_64` doesn't work, the exact reason why is beyond my understanding of how stdenvs are wired together, but https://github.com/NixOS/nixpkgs/issues/180771 has more context, and https://github.com/NixOS/nixpkgs/pull/256590 has a potential fix (it's for cross compilation, but it also changes how things are passed through stdenv, so it affects `pkgsStatic` which is implemented as cross compilation).

I think it's fine to keep this issue open to track `pkgsStatic.coreutils` specifically, but do note that in general `pkgsStatic` / cross compiled packages aren't checked so they break a lot. I suggest setting up your own nix ci to verify whether upstream nixpkgs bumps will break these packages if you care about them so you can open issues immediately after they get broken.

In the meantime can you verify that the PR fixes your issue?
