From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: enable strictDeps
Date: Tue, 23 Jan 2024 15:57:31 +0000
Message-ID: <283252.rc1463512432@nixpkgs.nixlore.dev>
In-Reply-To: <283252.patch.ded8c868f688@nixpkgs.nixlore.dev>
References: <283252@nixpkgs.nixlore.dev> <283252.patch.ded8c868f688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283252#discussion_r1463512432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -59,10 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeCheckInputs = [
>      python3
> -    which
> +    systemdMinimal

Maybe we should patch it in https://github.com/martinpitt/umockdev/blob/6a1d57a80a511c8a6cc8a0756673d4f5f0f53146/src/umockdev-record.vala#L226 so that it works at runtime?
