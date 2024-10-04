From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Fri, 04 Oct 2024 00:14:30 +0000
Message-ID: <346043.rc1786960676@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786960676
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      --replace-fail '/usr/bin/xcrun' '${buildPackages.xcbuild.xcrun}/bin/xcrun'
> +
> +    sed -e '/^WORKTMP/{
> +      n;n;n;n;n;n
> +      i trap '"'"'rm -rf -- "\$WORKTMP"'"'"' EXIT
> +    }' \
> +      -e '2i MIGCC=''${MIGCC-${buildPackages.targetPackages.clang}/bin/${buildPackages.targetPackages.clang.targetPrefix}clang}' \
> +      -i "$out/bin/mig"

I don’t want to have to update patches when Apple moves things around. 😕
