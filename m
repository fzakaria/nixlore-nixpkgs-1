From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans: init at 1.2, libbassmidi: init at 2.4.15.3
Date: Wed, 31 Jul 2024 11:48:05 +0000
Message-ID: <321129.rc1698375023@nixpkgs.nixlore.dev>
In-Reply-To: <321129.patch.46bbcb7efef5@nixpkgs.nixlore.dev>
References: <321129@nixpkgs.nixlore.dev> <321129.patch.46bbcb7efef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321129#discussion_r1698375023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vg/vgmtrans/package.nix b/pkgs/by-name/vg/vgmtrans/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +        lib.optionalString stdenv.isAarch64 "aarch64/"
> +        + lib.optionalString stdenv.hostPlatform.isUnix "lib"
> +        + "bass{,midi}"
> +        + stdenv.hostPlatform.extensions.sharedLibrary;
> +    in
> +    ''
> +      # Make the bundled libbass visible to autoPatchelfHook
> +      install -D ../lib/bass/${dylibs} -t $out/lib

```suggestion
      install -D ../lib/bass/${sharedLibs} -t $out/lib
```
dylibs is darwin specific
