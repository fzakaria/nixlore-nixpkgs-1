From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Fri, 29 Nov 2024 21:11:07 +0000
Message-ID: <354018.c2508667477@nixpkgs.nixlore.dev>
In-Reply-To: <354018@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#issuecomment-2508667477
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build using
> 
> ```shell
> $ nix-build -A pkgs.nexusmods-app.passthru.tests
> ```

That finishes in less than a second on my machine, with no feedback and exit code 0. Adding `--check` does not change the outcome.

`nix-build -A nexusmods-app --check` fails with this interesting message:

> error: derivation '/nix/store/5xzldg25sballz8119xvrjsfrfjr9xdj-nexusmods-app-0.6.3.drv' may not be deterministic: output '/nix/store/7ccpwslwpnig1gfz99mbsq946bzb9vi9-nexusmods-app-0.6.3' differs
