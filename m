From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] buildLinux: kernel.configEnv: fix overridinig
Date: Wed, 18 Dec 2024 17:13:53 +0000
Message-ID: <366200.r2512429281@nixpkgs.nixlore.dev>
In-Reply-To: <366200@nixpkgs.nixlore.dev>
References: <366200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366200#pullrequestreview-2512429281
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Such change doesn't change the `drvPath` of both `linux` and `linux.configEnv`, but makes `configEnv.drvPath` change when `linux` gets overridden via `overrideAttrs`.

```console
nixpkgs_factor-lang on  HEAD (fda6283) [$] 
❯ git switch -d origin/backport-364679-to-release-24.11 
HEAD is now at fda6283e0ccd buildLinux: kernel.configEnv: comply with overrideAttrs

nixpkgs_factor-lang on  HEAD (fda6283) [$] 
❯ nix eval --impure --expr "(import ./. { }).linux.configEnv.drvPath"
"/nix/store/61382qvyw8dxf2j0mggdhx87bwayiwv3-linux-6.6.66.drv"

nixpkgs_factor-lang on  HEAD (fda6283) [$] 
❯ nix eval --impure --expr "((import ./. { }).linux.overrideAttrs { ans = 42; }).configEnv.drvPath"
"/nix/store/92419i7kpckycmccmlvib8nx7azbzgs8-linux-6.6.66.drv"

nixpkgs_factor-lang on  HEAD (fda6283) [$] 
❯ git switch -d HEAD~1
Previous HEAD position was fda6283e0ccd buildLinux: kernel.configEnv: comply with overrideAttrs
HEAD is now at 6043d8055950 qemu: 9.1.1 -> 9.1.2

nixpkgs_factor-lang on  HEAD (6043d80) [$] 
❯ nix eval --impure --expr "(import ./. { }).linux.configEnv.drvPath"
"/nix/store/61382qvyw8dxf2j0mggdhx87bwayiwv3-linux-6.6.66.drv"

nixpkgs_factor-lang on  HEAD (6043d80) [$] 
❯ nix eval --impure --expr "((import ./. { }).linux.overrideAttrs { ans = 42; }).configEnv.drvPath"
"/nix/store/61382qvyw8dxf2j0mggdhx87bwayiwv3-linux-6.6.66.drv"
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
