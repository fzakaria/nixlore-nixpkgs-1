From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 22 Jun 2025 18:01:05 +0000
Message-ID: <415184.c2994351165@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-2994351165
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn What happens if you run this on aarch64 with the tests disabled?
```shell
nix-shell -E "with import $PWD {}; mkShell {buildInputs = [(python3.withPackages (p: [p.snappy]))];}" --command "python -c 'import snappy; M = snappy.Manifold(\"m015\"); M.chern_simons(); cs, accuracy = M.chern_simons(accuracy=True); print(cs); print(accuracy in (8, 9, 56))'"
```
