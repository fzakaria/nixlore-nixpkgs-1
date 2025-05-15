From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:54:08 +0000
Message-ID: <406825.rc2091789837@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091789837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

> No, there is only one Nix with hash `BBBB`. However, since Nix with hash `BBBB` is used within the eval drv, Nix scans `$out/paths`, notices it has `BBBB` in it, and treats it as a dependency of the file.

Aha, I see what you mean. And when you "obfuscate", aka compress, it in the nix store, then nix doesn't treat it as a dependency, OK.

But why is that important? I don't see the connection. Nix can happily treat it as a dependency or not, this doesn't change anything (?). We are not copying closures around between machines, but *only* the JSON file.
