From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relagit: init at 0.16.11
Date: Wed, 04 Mar 2026 02:21:42 +0000
Message-ID: <400061.rc2881446102@nixpkgs.nixlore.dev>
In-Reply-To: <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev> <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061#discussion_r2881446102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +let
> +  targetSpecificBuildArgs =
> +    {
> +      "aarch64-darwin" = "--mac --arm64";
> +      "x86_64-darwin" = "--mac --x64";
> +      "x86_64-linux" = "--linux --x64";
> +    }
> +    ."${stdenv.hostPlatform.system}" or (throw "arch not supported");

```suggestion
    ."${stdenv.hostPlatform.system}" or (throw "relagit: arch ${stdenv.hostPlatform.system} not supported");
```
