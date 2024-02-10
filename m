From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sat, 10 Feb 2024 06:42:19 +0000
Message-ID: <287593.rc1484993258@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1484888201@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1484888201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1484993258
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    dontInstall = true;
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-IOrW26Nq+9PYWlzUSpPBfkv3jzs5VlfF0JVFaUCDMmw=";
> +  };

`pnpm --dir web run build` just runs `tsc && vite build`, as specified in `package.json`. Neither of these claim to be reproducible build tools (I don't think), but I believe that `buildNpmPackage` or `mkYarnPackage` would execute those commands in the same way. Please correct me if I'm wrong.
