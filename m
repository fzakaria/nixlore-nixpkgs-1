From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sun, 21 Jul 2024 21:50:52 +0000
Message-ID: <327653.rc1685818424@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1680160722@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1680160722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1685818424
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -229,20 +343,9 @@ let
> [...]
> -          ar -cqs $libv8/lib/libv8.a @files
> -        else
> -          cat files | while read -r file; do
> -            ar -cqS $libv8/lib/libv8.a $file
> -          done
> -        fi
> -      ''}
> +      $AR -cqs $libv8/lib/libv8.a @files

You could set `env.AR` to `"${lib.getBin llvm}/bin/llvm-ar"` to play it really safe, but that’s not necessary.

Darwin bintools has been using `llvm-ar` since 23.11. Going forward, more tools will be switched to their LLVM versions as compatibility and stability improve. None are expected to switch back to their cctools versions.
