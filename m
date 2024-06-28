From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:33:47 +0000
Message-ID: <320328.rc1658355250@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658355250
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +    unpackPhase = ''
> +      unar $src
> +    '';
> +
> +    buildPhase = ''
> +      cd *snowsql-${version}-darwin_${arch}
> +      cat snowsql-darwin.pkg/Payload | gzip -d | cpio -idmv
> +      unzip SnowSQL.app/Contents/MacOS/snowsql-${version}-darwin_${arch}.zip -d zipped-content

```suggestion
      unzip SnowSQL.app/Contents/MacOS/snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}.zip -d zipped-content
```
