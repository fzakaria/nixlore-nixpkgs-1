From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frog-protocols: init at 0.01-unstable-2024-09-25
Date: Wed, 25 Sep 2024 22:36:27 +0000
Message-ID: <344515.rc1776066433@nixpkgs.nixlore.dev>
In-Reply-To: <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
References: <344515@nixpkgs.nixlore.dev> <344515.patch.64ac27b97fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344515#discussion_r1776066433
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frog-protocols/package.nix b/pkgs/by-name/fr/frog-protocols/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +  ];
> +
> +  passthru.updateScripts = nix-update-script { };

```suggestion
  passthru = {
    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
    updateScripts = unstableGitUpdater { };
  };
```

This can also be a quick smoke test. It'll ensure the version matches in stable releases as well
