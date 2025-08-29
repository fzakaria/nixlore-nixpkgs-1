From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 29 Aug 2025 10:03:45 +0000
Message-ID: <393287.rc2309748255@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2309748255
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

> As far as I can tell there's no tests for Limine at all

There are VM tests covering limine in a bunch of scenarios: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/limine

> This PR is just extending the existing script.

Which is awesome! As you discovered below with the discrepancy of generations, there's still a risk of unintended behavior involved. Especially later on, when we update the packages or the next person extends the script. So it'd be nice to have some test coverage, even in this PR :)

There seem to be no nixos vm tests for xen yet, though? That might make it more difficult.
