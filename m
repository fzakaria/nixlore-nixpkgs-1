From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/nix: 2.24 -> ...
Date: Sun, 11 May 2025 08:29:31 +0000
Message-ID: <404589.rc2083451928@nixpkgs.nixlore.dev>
In-Reply-To: <404589.patch.529143f3d77d@nixpkgs.nixlore.dev>
References: <404589@nixpkgs.nixlore.dev> <404589.patch.529143f3d77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404589#discussion_r2083451928
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -30,7 +30,7 @@ let
>        );
>      };
>  
> -  nix = nixVersions.nix_2_24;
> +  nix = nixVersions.nix_2_28;

Should we maybe change this to always point to `latest` nix?

It would only be updated by updating the pinned-nixpkgs anyway. But since all CI jobs always use the latest nix version via the install-nix-action, it might not make much sense to maintain an extra pin in here.
