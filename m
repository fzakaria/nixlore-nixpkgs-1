From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 17:52:12 +0000
Message-ID: <351315.c2439673241@nixpkgs.nixlore.dev>
In-Reply-To: <351315@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#issuecomment-2439673241
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hate to be the one to tell you this, but `tests.cc-wrapper.default` doesn’t work on Darwin even on `master` 🙃 (`/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/cc: line 254: mktemp: No such file or directory` – not sure why since `mktemp` is part of the `stdenv`, but I think it’s been like this for a while. I’ll take a look and see if I can fix it.)
> 
> FWIW I have built like a thousand derivations with this change to test .NET (which also goes through Swift).

broken by https://github.com/NixOS/nixpkgs/pull/349585

the fix is in staging https://github.com/NixOS/nixpkgs/pull/349589

tho https://github.com/NixOS/nixpkgs/pull/349585 could get backed out on master and merged to staging so the cc tests work at the end of the release cycle.
