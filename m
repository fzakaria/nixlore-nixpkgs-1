From: "kallisti-dev" <kallisti-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sun, 19 Jan 2025 00:55:37 +0000
Message-ID: <374697.c2600373030@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600373030
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing all of the `--skip` flags works for me on darwin:

For example in the following overlay: 
```nix
self: super: {
  ruff = super.ruff.overrideAttrs (oldAttrs: {
    checkFlags = [];
  });
}
```

Perhaps these flags are no longer needed?


### nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`
