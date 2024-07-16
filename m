From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Tue, 16 Jul 2024 23:18:59 +0000
Message-ID: <327653.rc1680161586@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1680160722@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1680160722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1680161586
X-GitHub-Login: tie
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

In the future, ideally, we should update v8 package and avoid using nodejs as v8 library provider.
