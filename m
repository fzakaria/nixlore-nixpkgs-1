From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lcov: set correct version
Date: Thu, 26 Jun 2025 06:19:00 +0000
Message-ID: <419049.rc2168231509@nixpkgs.nixlore.dev>
In-Reply-To: <419049.patch.b8c668b49c8a@nixpkgs.nixlore.dev>
References: <419049@nixpkgs.nixlore.dev> <419049.patch.b8c668b49c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419049#discussion_r2168231509
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
> @@ -58,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Nit: stdenv.mkDerivation has that "canExecute" logic, so doInstallCheck can be simply "true".
