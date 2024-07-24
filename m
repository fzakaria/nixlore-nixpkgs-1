From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 01:37:42 +0000
Message-ID: <318226.rc1689000052@nixpkgs.nixlore.dev>
In-Reply-To: <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.patch.8c9c8ade2f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689000052
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> [cmFindPackageCommand.cxx#L2715](https://github.com/Kitware/CMake/blob/01a111d97f71cd9f5534e2cc36024209c6b34708/Source/cmFindPackageCommand.cxx#L2715)
looks like there are a few more paths. lib{32,64,x32} and lib/ARCH whatever ARCH expands to

I haven't seen many paths other than `{lib,share}/cmake` (except for python packages), but it seems like we're going to have to mirror a bit of cmake's logic and we already found some of it surprising/unpredictable. It could easily be that cmake abuses these prefices for more cursed things, but I think I still like the approach in this pr (limiting cmake's vision)
