From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.libssh2: unbreak
Date: Sun, 10 Aug 2025 13:15:51 +0000
Message-ID: <424042.rc2265281024@nixpkgs.nixlore.dev>
In-Reply-To: <424042.patch.d88cba942be7@nixpkgs.nixlore.dev>
References: <424042@nixpkgs.nixlore.dev> <424042.patch.d88cba942be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424042#discussion_r2265281024
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3218,6 +3218,19 @@ with haskellLib;
>    # and therefore aren't uploaded to hackage
>    # Needs to be fixed upstream
>    haskore = dontCheck (doJailbreak super.haskore);
> +
> +  # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
> +  libssh2 = overrideSrc {
> +    version = "unstable-2025-04-03";

`pkgs/README.md` prescribes

```suggestion
    version = "0.2.0.9-unstable-2025-04-03";
```

now.
