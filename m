From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:17:07 +0000
Message-ID: <320328.rc1658335667@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658335667
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +    postFixup =
> +      if arch == "arm64"
> +      then ''
> +        install_name_tool -change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib $out/bin/snowsql
> +        install_name_tool -change /usr/lib/libz.1.dylib ${zlib}/lib/libz.1.dylib $out/bin/snowsql
> +      ''
> +      else "";
> +  }

Close parenthesis opened before `finalAttrs` on the `stdenvNoCC.mkDerivation) line above.
```suggestion
  })
```
