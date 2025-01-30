From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: refactor environment variables
Date: Thu, 30 Jan 2025 21:04:50 +0000
Message-ID: <377101.rc1936297377@nixpkgs.nixlore.dev>
In-Reply-To: <377101.patch.8cf9f6255c79@nixpkgs.nixlore.dev>
References: <377101@nixpkgs.nixlore.dev> <377101.patch.8cf9f6255c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377101#discussion_r1936297377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -87,18 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  YARN_ENABLE_TELEMETRY = "0";
> -
> -  ZIPLINE_DOCKER_BUILD = "true";
> +  env = environment // {
> +    YARN_ENABLE_TELEMETRY = "0";
> +    ZIPLINE_DOCKER_BUILD = "true";
> +  };

```suggestion
  env = {
    YARN_ENABLE_TELEMETRY = "0";
    ZIPLINE_DOCKER_BUILD = "true";
  } // environment;
```
otherwise we cannot override those variables
