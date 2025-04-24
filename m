From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshieldv3: init at 0.2.2
Date: Thu, 24 Apr 2025 11:31:44 +0000
Message-ID: <401312.rc2058170331@nixpkgs.nixlore.dev>
In-Reply-To: <401312.patch.3d94ec323e89@nixpkgs.nixlore.dev>
References: <401312@nixpkgs.nixlore.dev> <401312.patch.3d94ec323e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401312#discussion_r2058170331
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unshieldv3/package.nix b/pkgs/by-name/un/unshieldv3/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    for i in $src/test-data/*.Z; do
> +      mkdir -p test
> +      $out/bin/unshieldv3 extract $i test
> +    done
> +
> +    runHook postInstallCheck
> +  '';

Maybe that is being pedantic, but do you think that this could be done in `checkPhase` or `postCheck`?
