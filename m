From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-cli: init at 0.2.2
Date: Mon, 23 Sep 2024 15:43:01 +0000
Message-ID: <343618.rc1771697911@nixpkgs.nixlore.dev>
In-Reply-To: <343618.rc1770648331@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev> <343618.rc1770648331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618#discussion_r1771697911
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-cli/test-simple.nix b/pkgs/by-name/en/ente-cli/test-simple.nix
> @@ -0,0 +1,14 @@
> [...]
> +}:
> +
> +runCommand "ente-cli-test" { } ''
> +  set -euo pipefail
> +
> +  ${callPackage ./fix-env-sh.nix { }}
> +
> +  ${lib.getExe ente-cli} version > $out

Done.
Refactored a bit and used `makeShellWrapper` because `versionCheckHook` runs in a clean env.
