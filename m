From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 13 Dec 2023 21:30:11 +0000
Message-ID: <271885.rc1425905075@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1425905075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +    npmDepsHash = "sha256-4dgFxEvMnp+35nSQNsEchtN1qoS5X2KzEbLPvMnyR+k=";
> +
> +    NODE_ENV = "production";
> +    NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +    postPatch = "cd website";
> +
> +    installPhase = "cp -r help $out";

```suggestion
    preBuild = ''
      cd website
    '';

    installPhase = ''
      cp -r help $out
    '';
```
