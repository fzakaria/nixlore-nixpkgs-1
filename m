From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Fri, 25 Apr 2025 03:42:39 +0000
Message-ID: <400649.rc2059517218@nixpkgs.nixlore.dev>
In-Reply-To: <400649.rc2058161890@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.rc2058161890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2059517218
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
> @@ -46,6 +46,25 @@ let
> [...]
> +        for i in ${cmd}; do
> +          if [[ $i =~ ^test- ]]; then
> +            cat $(which $i)
> +          fi
> +        done
> +        exit 1
> +      fi
> +    '';

apparently lib.concatLines adds a newline at the end as well so I used builtins.concatStringsSep but otherwise this worked!
