From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: fix extraPolicies
Date: Tue, 15 Apr 2025 05:23:34 +0000
Message-ID: <398612.c2803842978@nixpkgs.nixlore.dev>
In-Reply-To: <398612@nixpkgs.nixlore.dev>
References: <398612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398612#issuecomment-2803842978
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can quickly test if this works with

```nix
nix-build --expr 'with import (builtins.getFlake github:DaniD3v/nixpkgs/librewolf-fix) {}; librewolf.override {extraPolicies.NoDefaultBookmarks=false;}'
```

go to `about:policies` on both branches and see the difference
