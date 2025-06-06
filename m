From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Fri, 06 Jun 2025 21:45:06 +0000
Message-ID: <414234.c2950888339@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2950888339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, why you need to recompile the whole thing? Is it because the the following dyn links are not avail on nix?

NixOS is a dsitro, hence we try to compile everything on our own. Otherwise security updates to libraries would be even more impossible as they are right now and distro specific patches to some software would be hard to apply.

Also those links do not exist on NixOS but we could make it work with patchelf.

> On `aarch64` the page size patch should be done in addition ([emmett-framework/granian@`master`/.github/workflows/release.yml#L112-L115](https://github.com/emmett-framework/granian/blob/master/.github/workflows/release.yml?rgh-link-date=2025-06-05T20%3A56%3A25Z#L112-L115)).

We already do that for jemalloc https://github.com/NixOS/nixpkgs/blob/a2f6ea7977d52b9af075a9c2caa014ec7e6a941c/pkgs/development/libraries/jemalloc/default.nix#L78

> Anyways, if the build process is too painful for nix

Na, so far we can do everything, we just need to figure out what and where exactly 😂
