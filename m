From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: compress man pages
Date: Tue, 25 Nov 2025 22:44:10 +0000
Message-ID: <419503.rc2561765424@nixpkgs.nixlore.dev>
In-Reply-To: <419503.rc2556351097@nixpkgs.nixlore.dev>
References: <419503@nixpkgs.nixlore.dev> <419503.rc2556351097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419503#discussion_r2561765424
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -100,5 +100,6 @@ runCommand basicEnv.name cmdArgs ''
>          lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"
>        }gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
>      done
> +    compressManPages $out

Thanks!
