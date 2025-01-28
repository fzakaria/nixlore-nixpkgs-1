From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: fix darwin build
Date: Tue, 28 Jan 2025 13:23:46 +0000
Message-ID: <377549.rc1932158863@nixpkgs.nixlore.dev>
In-Reply-To: <377549.patch.e41b7ced5125@nixpkgs.nixlore.dev>
References: <377549@nixpkgs.nixlore.dev> <377549.patch.e41b7ced5125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377549#discussion_r1932158863
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -98,43 +101,49 @@ stdenv.mkDerivation {
> [...]
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform.isLinux) ''
> +      # maps need no pos-processing on linux, therefore linking them is ok
> +      rm -rf ./Maps
> +      ln -s ${unpackIso}/Maps .
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
> +      # Maps need post processing on darwin, so need copying

Minor spelling and wording correction for consistency
```suggestion
      # Maps need post-processing on darwin, therefore need to be copied
```
