From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] Fix `nix flake show --all-systems` from failing
Date: Wed, 10 Jul 2024 19:17:53 +0000
Message-ID: <326161.c2221253426@nixpkgs.nixlore.dev>
In-Reply-To: <326161@nixpkgs.nixlore.dev>
References: <326161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326161#issuecomment-2221253426
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the exact same bootstrap error:

```
evaluating 'checks.armv5tel-linux.nixosSystemAcceptsLib'...
      error:
             … while calling the 'head' builtin
               at /nix/store/i9syjxw0famqkabw2d01n723m3sc7vdn-source/lib/attrsets.nix:1575:11:
               1574|         || pred here (elemAt values 1) (head values) then
               1575|           head values
                   |           ^
               1576|         else

             … while evaluating the attribute 'value'
               at /nix/store/i9syjxw0famqkabw2d01n[72](https://github.com/DeterminateSystems/flakehub-mirror/actions/runs/9880125171/job/27287937454#step:7:74)3m3sc7vdn-source/lib/modules.nix:809:9:
                808|     in warnDeprecation opt //
                809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
                   |         ^
                810|         inherit (res.defsFinal') highestPrio;

             … while evaluating the option `system.build.toplevel':

             … while evaluating definitions from `/nix/store/i9syjxw0famqkabw2d01n723m3sc7vdn-source/nixos/modules/system/activation/top-level.nix':

             (stack trace truncated; use '--show-trace' to show the full, detailed trace)

             error: missing bootstrap url for platform armv5te-unknown-linux-gnueabi
```

...which I think makes sense, because the PR which fixed it in master never was backported to stable. Right?
