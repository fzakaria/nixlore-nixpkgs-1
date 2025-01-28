From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: fix darwin build
Date: Tue, 28 Jan 2025 13:22:36 +0000
Message-ID: <377549.rc1932157054@nixpkgs.nixlore.dev>
In-Reply-To: <377549.patch.e41b7ced5125@nixpkgs.nixlore.dev>
References: <377549@nixpkgs.nixlore.dev> <377549.patch.e41b7ced5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377549#discussion_r1932157054
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -98,43 +101,49 @@ stdenv.mkDerivation {
> [...]
> -
> +      # NOTE: OldUnreal patch doesn't include these folders on linux but could in the future
> +      # on darwin it does, but they are empty
> +      rm -rf ./{Music,Sounds}
> +      ln -s ${unpackIso}/{Music,Sounds} .
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform.isLinux) ''
> +      # maps need no pos-processing on linux, therefore linking them is ok

Minor spelling correction:
```suggestion
      # maps need no post-processing on linux, therefore linking them is ok
```
