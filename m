From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit{,-server}: init at 1.19.0
Date: Wed, 11 Sep 2024 21:20:20 +0000
Message-ID: <322432.rc1755641806@nixpkgs.nixlore.dev>
In-Reply-To: <322432.patch.457e409607d8@nixpkgs.nixlore.dev>
References: <322432@nixpkgs.nixlore.dev> <322432.patch.457e409607d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322432#discussion_r1755641806
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httptoolkit-server/package.nix b/pkgs/by-name/ht/httptoolkit-server/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  fetchzip,
> +  writeShellScriptBin,
> +  nss,
> +}:
> +
> +let
> +  nodejs = nodejs_20;
> +  buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };

```suggestion
  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_20; };
```
Since you're not using `nodejs` anywhere else this should be fine.
