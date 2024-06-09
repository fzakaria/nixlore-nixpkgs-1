From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: make the build reproducible
Date: Sun, 09 Jun 2024 11:49:17 +0000
Message-ID: <318499.c2156461661@nixpkgs.nixlore.dev>
In-Reply-To: <318499@nixpkgs.nixlore.dev>
References: <318499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318499#issuecomment-2156461661
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM 

**Current Master**
Result of `nix-build -A refind --check` on current master:
`error: derivation '/nix/store/nif8vnzh5j65s3hlzjf88ca9af0kfvag-refind-0.14.2.drv' may not be deterministic: output '/nix/store/sq3rgaih1cmkpdj8qwi636q6cjr1yplm-refind-0.14.2' differs`

**PR 318499**
Result of `nixpkgs-review pr 318499`
`1 package built: refind`

Result of `nix-build -A refind --check`
No errors (i.e. build is reproducible).
