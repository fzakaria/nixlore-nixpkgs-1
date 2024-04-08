From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: use pkgs.autoAddDriverRunpath
Date: Mon, 08 Apr 2024 21:29:11 +0000
Message-ID: <300292.r1987434598@nixpkgs.nixlore.dev>
In-Reply-To: <300292@nixpkgs.nixlore.dev>
References: <300292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300292#pullrequestreview-1987434598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds as expected and loads fine, merging I can move forward with deprecation PR.

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-300292]$ nix-build -E 'with import ./nixpkgs { config.cudaSupport = true; }; btop'
/nix/store/qhay5m4wd3ihw73ibrxma67lwid2aq2p-btop-1.3.2

[nix-shell:/home/jon/.cache/nixpkgs-review/pr-300292]$ objdump -x ./result/bin/btop | grep RUNPATH
  RUNPATH              /run/opengl-driver/lib:/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
```
