From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 22 Feb 2024 20:02:29 +0000
Message-ID: <290643.rc1499873449@nixpkgs.nixlore.dev>
In-Reply-To: <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
References: <290643@nixpkgs.nixlore.dev> <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643#discussion_r1499873449
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/proj-data.nix b/pkgs/development/libraries/proj/proj-data.nix
> @@ -0,0 +1,59 @@
> [...]
> +      fi
> +
> +      cp $grid/!(*.sh|*.py) $out/
> +    done
> +
> +    shopt -u extglob
> +    runHook postInstall
> +  '';

Would you mind running this through `shellcheck --shell=bash -`? It does have a handful of issues. Ditto for the other shell scripts.
