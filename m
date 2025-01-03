From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemd missing explicit openssl dependency
Date: Fri, 03 Jan 2025 02:42:31 +0000
Message-ID: <369446.c2568627788@nixpkgs.nixlore.dev>
In-Reply-To: <369446@nixpkgs.nixlore.dev>
References: <369446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369446#issuecomment-2568627788
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have created https://github.com/NixOS/nixpkgs/pull/370076 as draft, do you mind to test that out?

Thanks for the PR! I will test it once my build machine is free (...currently doing a kernel rebuild, which takes forever).

> In overall, if you just want to override the systemd package that is used, you might want to consider something like ...

In my specific case, I am building an appliance image with `systemd-repart`. Using an overlay helps minimize image size since only one copy of systemd gets pulled in to the system closure.

> About your overall issue, please be aware that you need to disable the [coredump module](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.coredump.enable), if you compile systemd without coredump support (otherwise them module does fail)

Apologies for not mentioning this in the original reproducer. Yes, I have this in my configuration.
