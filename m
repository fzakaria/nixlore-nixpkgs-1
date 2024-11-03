From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Sun, 03 Nov 2024 09:37:05 +0000
Message-ID: <340184.rc1826940741@nixpkgs.nixlore.dev>
In-Reply-To: <340184.rc1826578303@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.rc1826578303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1826940741
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ln -r -s solve/nnsolve.scm solve/solve.scm
> +    substituteInPlace load.scm \
> +      --replace-fail '/usr/local/scmutils/' "$out/lib/mit-scheme/"
> +  '';
> +
> +  buildPhase = ''
> +    echo '(load "compile")' | mit-scheme --no-init-file --batch-mode --interactive
> +    echo '(load "load") (disk-save "edwin-mechanics.com")' | mit-scheme --no-init-file --batch-mode --interactive

I'll update the commit to include these changes.
