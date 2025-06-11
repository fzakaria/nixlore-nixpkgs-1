From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 13:11:26 +0000
Message-ID: <414882.c2962657072@nixpkgs.nixlore.dev>
In-Reply-To: <414882@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#issuecomment-2962657072
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When did we move away from the Perl-based switch-to-configration? IMHO, the first step should be just changing the default implementation, but keep both implementations (so that if/when regressions are detected, it's easy to roll back). Then, perhaps after a release cycle, remove the old implementation.

The default was changed in 24.11, along with a [release note](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) stating that the perl impl would be removed in 25.05:

> - The Rust rewrite of the `switch-to-configuration` program is now used for system activation by default.
>   If you experience any issues, please report them.
>   The original Perl script is deprecated and is planned for removal in the 25.05 release. It will remain accessible until then by setting `system.switch.enableNg` to `false`.

See prior discussion: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2962173072
