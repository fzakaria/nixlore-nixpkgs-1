From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-kms: refactor
Date: Thu, 29 May 2025 18:23:31 +0000
Message-ID: <409933.rc2114513266@nixpkgs.nixlore.dev>
In-Reply-To: <409933.rc2114444697@nixpkgs.nixlore.dev>
References: <409933@nixpkgs.nixlore.dev> <409933.rc2114444697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409933#discussion_r2114513266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-kms/default.nix b/pkgs/development/python-modules/google-cloud-kms/default.nix
> @@ -53,11 +54,18 @@ buildPythonPackage rec {
> [...]
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "google-cloud-kms-v[0-9.]+)"
> +    ];
> +  };

It does pick the correct tag if you specify `rev-prefix`.
