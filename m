From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Mon, 11 Nov 2024 16:57:23 +0000
Message-ID: <325824.rc1836965099@nixpkgs.nixlore.dev>
In-Reply-To: <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1836965099
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      owner = "ente-io";
> +      repo = "ente";
> +      sparseCheckout = [ "web" ];
> +      rev = "photos-v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-DqfUUXY79CndEqPT8TR4PasLtaSCtqZaV2kp10Vu4PQ=";
> +    }
> +    + "/web";

Could you be consistent with the pattern used in the other `ente-io` packages?

```
pkgs/by-name/en/ente-auth/package.nix-  src = fetchFromGitHub {
pkgs/by-name/en/ente-auth/package.nix:    owner = "ente-io";
pkgs/by-name/en/ente-auth/package.nix-    repo = "ente";
pkgs/by-name/en/ente-auth/package.nix-    sparseCheckout = [ "auth" ];
pkgs/by-name/en/ente-auth/package.nix-    rev = "auth-v${version}";
pkgs/by-name/en/ente-auth/package.nix-    hash = "sha256-me+fT79vwqBBNsRWWo58GdzBf58LNB4Mk+pmCLvn/ik=";
pkgs/by-name/en/ente-auth/package.nix-  };
pkgs/by-name/en/ente-auth/package.nix-
pkgs/by-name/en/ente-auth/package.nix-  sourceRoot = "${src.name}/auth";
--
pkgs/by-name/en/ente-cli/package.nix-  src = fetchFromGitHub {
pkgs/by-name/en/ente-cli/package.nix:    owner = "ente-io";
pkgs/by-name/en/ente-cli/package.nix-    repo = "ente";
pkgs/by-name/en/ente-cli/package.nix-    rev = "refs/tags/cli-v${version}";
pkgs/by-name/en/ente-cli/package.nix-    hash = "sha256-ynbljYl73XwCnt3RUNmOYdrN8FX3sJ+3qDhWa8m2YJs=";
pkgs/by-name/en/ente-cli/package.nix-    sparseCheckout = [ "cli" ];
pkgs/by-name/en/ente-cli/package.nix-  };
pkgs/by-name/en/ente-cli/package.nix-
pkgs/by-name/en/ente-cli/package.nix-  modRoot = "./cli";
--
pkgs/by-name/mu/museum/package.nix-  src = fetchFromGitHub {
pkgs/by-name/mu/museum/package.nix:    owner = "ente-io";
pkgs/by-name/mu/museum/package.nix-    repo = "ente";
pkgs/by-name/mu/museum/package.nix-    sparseCheckout = [ "server" ];
pkgs/by-name/mu/museum/package.nix-    rev = "photos-v${version}";
pkgs/by-name/mu/museum/package.nix-    hash = "sha256-aczWqK6Zymvl46fHN6QXT0f5V2lpC+8kpSbEoTiP+7k=";
pkgs/by-name/mu/museum/package.nix-  };
pkgs/by-name/mu/museum/package.nix-
pkgs/by-name/mu/museum/package.nix-  sourceRoot = "${src.name}/server";
```

Also, I'd advice to use `rev = "refs/tags/...` like in `ente-cli`.
