From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: use mesonCheckFlags
Date: Tue, 14 May 2024 10:45:18 +0000
Message-ID: <311613.rc1599799791@nixpkgs.nixlore.dev>
In-Reply-To: <311613.patch.16c029cc9ab2@nixpkgs.nixlore.dev>
References: <311613@nixpkgs.nixlore.dev> <311613.patch.16c029cc9ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311613#discussion_r1599799791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folks/default.nix b/pkgs/development/libraries/folks/default.nix
> @@ -91,11 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # Prevents e-d-s add-contacts-stress-test from timing out
> -  checkPhase = ''
> -    runHook preCheck
> -    meson test --timeout-multiplier 4
> -    runHook postCheck
> -  '';
> +  mesonCheckFlags = [ "--timeout-multiplier" "4" ];

Could you please move the comment inside so that it does not get disconnected if more flags are added?
