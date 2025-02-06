From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix operator<< for shared_ptr and intrusive_ptr
Date: Thu, 06 Feb 2025 06:30:05 +0000
Message-ID: <376024.rc1944172523@nixpkgs.nixlore.dev>
In-Reply-To: <376024.patch.9f93116aa068@nixpkgs.nixlore.dev>
References: <376024@nixpkgs.nixlore.dev> <376024.patch.9f93116aa068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376024#discussion_r1944172523
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -222,6 +222,15 @@ stdenv.mkDerivation {
>          extraPrefix = "libs/python/";
>          hash = "sha256-0IHK55JSujYcwEVOuLkwOa/iPEkdAKQlwVWR42p/X2U=";
>        })
> +    ]
> +    ++ lib.optional (lib.versionAtLeast version "1.87") [

This will most likely break with version 1.88. You could use
```suggestion
    ++ lib.optional ((builtins.compareVersions version "1.87") == 0) [
```
