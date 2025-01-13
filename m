From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: use llvm-readtapi instead of tapi
Date: Mon, 13 Jan 2025 12:25:59 +0000
Message-ID: <372801.rc1913110706@nixpkgs.nixlore.dev>
In-Reply-To: <372801.patch.e30ba30304db@nixpkgs.nixlore.dev>
References: <372801@nixpkgs.nixlore.dev> <372801.patch.e30ba30304db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372801#discussion_r1913110706
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -10,36 +10,32 @@ in
> [...]
> +        ' > usr/lib/$libSystem~
> +        # Convert libSystem back to tbd-v4 because not all tooling supports the JSON-based format yet.
> +        llvm-readtapi -delete-input --filetype=tbd-v4 usr/lib/$libSystem~ -o usr/lib/$libSystem
>        done
> -
> -      # Rewrite the text-based stubs to v4 using `tapi`. This ensures a consistent format between SDK versions.
> -      # tbd-v4 also drops certain elements that are no longer necessary (such as GUID lists).
> -      find . -name '*.tbd' -type f \

Any particular reason this was using `find` if there's only one tbd file?
