From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Wed, 25 Jun 2025 19:10:31 +0000
Message-ID: <397648.rc2167431032@nixpkgs.nixlore.dev>
In-Reply-To: <397648.rc2129946793@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev> <397648.rc2129946793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#discussion_r2167431032
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -106,6 +106,42 @@ stdenv.mkDerivation rec {
> [...]
> +          ln -s "../../../../../../sass/sass.js" "$sass_bin"
> +          ;;
> +        "node_modules/@vitejs/plugin-basic-ssl/node_modules/vite/node_modules/.bin/sass")
> +          ln -s "../../../../../../sass/sass.js" "$sass_bin"
> +          ;;
> +      esac
> +    fi
> +    done

What I want to understand here is:

Does `sass-embedded` work here? Why not?

Why are we choosing to replace it with `sass`?
This is potentially just adding more maintenance burden.
