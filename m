From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 23:24:16 +0000
Message-ID: <359152.rc1861339774@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861327385@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861327385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861339774
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +          echo "Unable to resolve: $symlink"
> +          rm $symlink
> +        fi
> +      done
> +
> +      # Step 3: Fix permissions
> +      find $out -exec chmod ugo+rX {} +
> +      find $out -exec chmod ugo-ws {} +

IIUC the permissions that can be in `/nix/store` entries are rather limited. They must be world-readable and read-only. No 'special permissions' (sticky, setuid, setgid) are allowed.
