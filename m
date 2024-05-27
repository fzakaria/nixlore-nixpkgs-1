From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: 1.5.6 -> 2.0.7
Date: Mon, 27 May 2024 01:00:29 +0000
Message-ID: <314308.rc1615375679@nixpkgs.nixlore.dev>
In-Reply-To: <314308.patch.fca39cfa44c4@nixpkgs.nixlore.dev>
References: <314308@nixpkgs.nixlore.dev> <314308.patch.fca39cfa44c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314308#discussion_r1615375679
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/teller/default.nix b/pkgs/development/tools/teller/default.nix
> @@ -1,70 +1,57 @@
> [...]
>  
> -    runHook postCheck
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/teller --version 2>&1 | grep ${version};
>    '';
>  
>    passthru.updateScript = nix-update-script { };

This could probably be removed, but happy to do so in a future PR where we also migrate the teller derivation [to `by-name`](https://github.com/NixOS/nixpkgs/blob/fca39cfa44c472e644a318acee872da33c2985ce/pkgs/top-level/all-packages.nix#L17873).
