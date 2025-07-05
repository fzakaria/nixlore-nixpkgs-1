From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 05 Jul 2025 09:30:37 +0000
Message-ID: <421159.rc2187015731@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2187015731
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    ''
> +      mkdir -p $out/lib
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +      mv $out/bin/proton-mail-export.so $out/lib
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      mv $out/bin/proton-mail-export.dylib $out/lib

```suggestion
    ''
      install -Dm644 $out/bin/proton-mail-export.${stdenv.hostPlatform.extensions.library} -t $out/lib
```
