From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: split includes to separate output
Date: Thu, 04 Jul 2024 07:06:50 +0000
Message-ID: <324400.c2208265723@nixpkgs.nixlore.dev>
In-Reply-To: <324400@nixpkgs.nixlore.dev>
References: <324400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324400#issuecomment-2208265723
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit torn on this, what's the point if the default output can't compile anything useful?

What do you mean? The default output references the `include` output.

> I think the difference in closure size is negligible.

It's not:
```console
$ nix path-info -S "$(nix-build --no-out-link -E '(import <nixpkgs> {}).callPackage ./package.nix {}')"
/nix/store/c7d1kz9rlj38k9w8n8smmp6msq2x0994-ldc-test	 1257047336

$ nix path-info -S "$(nix-build --no-out-link -E '(import ../../../work/extern/nixpkgs {}).callPackage ./package.nix {}')"
/nix/store/rsr7y65w6kirsr88idbqn01yhd90dhwp-ldc-test	   78766032
```
