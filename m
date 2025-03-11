From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sioyek: 2.0.0-unstable-2025-02-20 -> 2.0.0-unstable-2025-03-11; replace nix-update
Date: Tue, 11 Mar 2025 10:32:12 +0000
Message-ID: <388866.rc1988921845@nixpkgs.nixlore.dev>
In-Reply-To: <388866.patch.bba169e23d80@nixpkgs.nixlore.dev>
References: <388866@nixpkgs.nixlore.dev> <388866.patch.bba169e23d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388866#discussion_r1988921845
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -74,12 +74,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  };
> +  # keep disabled until https://github.com/Mic92/nix-update/issues/321 is fixed
> +  # passthru.updateScript = nix-update-script {
> +  #   extraArgs = [
> +  #     "--version"
> +  #     "branch=development"
> +  #   ];
> +  # };

Could something like this be an alternative?

```suggestion
  passthru.updateScript = unstableGitUpdater {
    branch = "development"
  };
```
