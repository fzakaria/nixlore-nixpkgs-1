From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Mon, 21 Oct 2024 16:39:35 +0000
Message-ID: <347867.rc1809148857@nixpkgs.nixlore.dev>
In-Reply-To: <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1809148857
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -54,6 +60,11 @@ stdenv.mkDerivation rec {
>        -e 's/^COMPILER :=.*/COMPILER = $(CC)/' \
>        mk/common.mk
>  
> +    sed -i \
> +      -e 's/^GIT_TAG ?=.*/GIT_TAG = ${version}/' \
> +      -e 's/^GIT_COMMIT ?=.*/GIT_COMMIT = ${src.rev}/' \

Isn't this the same as `makeFlags = [ "GIT_TAG=..." ...]`?
