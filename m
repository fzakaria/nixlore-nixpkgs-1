From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:49:23 +0000
Message-ID: <406825.rc2091782984@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091782984
X-GitHub-Login: winterqt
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

Let me clarify:

> nix with hash AAAA, because it's part of the tooling that creates the file (that's what you're saying, I disagree)

You're correct, this would *not* happen.

> Another nix with hash BBBB, because it's part of the tooling (as above, we disagree). If the duplicate was removed, that's another variation with the same outcome.

No, there is only one Nix with hash `BBBB`. However, since Nix with hash `BBBB` is used within the eval drv, Nix scans `$out/paths`, notices it has `BBBB` in it, and treats it as a dependency of the eval output.
