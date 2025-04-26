From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Sat, 26 Apr 2025 15:52:12 +0000
Message-ID: <375435.rc2061412073@nixpkgs.nixlore.dev>
In-Reply-To: <375435.patch.ebe6bca005de@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.patch.ebe6bca005de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2061412073
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -349,4 +349,7 @@ stdenv.mkDerivation (
>          }
>          // (args.meta or { });
>      }
> +  // lib.optionalAttrs stdenv.hostPlatform.useBolt {

No need for conditional. (Avoiding mass rebuild is not worth it.)
