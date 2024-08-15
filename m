From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: fix missing distutils
Date: Thu, 15 Aug 2024 14:59:34 +0000
Message-ID: <334601.rc1718531339@nixpkgs.nixlore.dev>
In-Reply-To: <334601.rc1716957999@nixpkgs.nixlore.dev>
References: <334601@nixpkgs.nixlore.dev> <334601.rc1716957999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334601#discussion_r1718531339
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
> @@ -44,7 +44,8 @@ let
>      ];
>  
>      nativeBuildInputs = [
> -      python3
> +      # gyp from node_modules wants to import distutils
> +      python311

It is, but the script falls back to distutils if it can't find setuptools.
