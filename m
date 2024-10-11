From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 11:36:58 +0000
Message-ID: <347867.rc1796832312@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796703939@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796703939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796832312
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch

In case of drivers we actually kind of do, because they usually aren't at the nixos' predictable location. The dynamic loading behaviour we want pretty much for all apps is:

0. Test LD_PRELAOD and LD_LIBRARY_PATH because these are meant to be the "overrides"
1. Try the "pure" /nix/store paths flashed into the DT_RUNPATHs (or equivalents, in future)
2. If loading a kernel-locked userspace driver, try nixos' predictable impure locations (`@driverLink@/lib`)
3. If loading a kernel-locked userspace driver, try the normal "fhs" flow with the global `/etc/ld.so.{cache,conf}` but ensure some kind of isolation (cf. e.g. the libcapsule discussions elsewhere on github and on matrix). We never implemented this last bit in any consistent manner because complications, but in principle it's something to consider
