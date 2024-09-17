From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Tue, 17 Sep 2024 08:16:46 +0000
Message-ID: <319501.rc1762615329@nixpkgs.nixlore.dev>
In-Reply-To: <319501.patch.085709a41c5c@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev> <319501.patch.085709a41c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#discussion_r1762615329
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/packages/server";
> +
> +  npmDeps = importNpmLock {
> +    npmRoot = "${src}/packages/server";
> +    packageLock = lib.importJSON ./package-lock.json;
> +  };

```suggestion
  npmDeps = importNpmLock {
    package = lib.importJSON ./package.json; # you need to vendor also this file
    packageLock = lib.importJSON ./package-lock.json;
  };
```

IFD is a nix feature allowed by default in nix but forbidden in nixpkgs. My change above eliminates it but introduces other errors that I wasn't able to quickly fix.
Use 
```
nix --option allow-import-from-derivation false build .#vtsls -L --no-eval-cache
```

from your nixpkgs directory to be sure that there are no IFDs (I'm also assuming flakes with the command above).
Anyway how did you get the `package-lock.json` file? Did you use `npm i --package-lock-only`? In that case it means that we are using different packages versions than upstream.

I saw that there is a package called `pnpm-lock-export` that should convert the original `pnpm-lock.yaml` file to a `package-lock.json` but it fails with that specific lockfile. There is also [pnpm-lock-to-npm-lock](https://github.com/jakedoublev/pnpm-lock-to-npm-lock) but I haven't tried since it's not in Nixpkgs. However I believe you should document in a comment the needed to command to generate the lockfile, or even better, write an update script that does it automatically.
