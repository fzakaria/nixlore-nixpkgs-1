From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Wed, 22 Oct 2025 17:32:45 +0000
Message-ID: <413097.c3433456081@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-3433456081
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I see the value in this approach.

The `meta.maintainers` option already evaluates to an attrset mapping "filenames" to "maintainer entries".

If we want to know who are the maintainers of a specific module, we can:

1. Evaluate a NixOS configuration that imports the module\*
2. Read `config.meta.maintainers."filename"`


\*It doesn't need to be a fully blown NixOS configuration with all modules, but that's probably the simplest approach. The minimal eval would just import `{ _module.check = false; }`, the module that declares the `meta.maintainers` option, and the module we want to know the maintainers of. With this minimal approach, we will often need to stub some module args (e.g. `pkgs`), so using a "real" (but empty) NixOS configuration is simpler.
