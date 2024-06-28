From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:18:24 +0000
Message-ID: <320328.rc1658337210@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658337210
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +    nativeBuildInputs = [unar cpio unzip gzip zlib];
> +
> +    unpackPhase = ''
> +      unar $src
> +    '';
> +
> +    buildPhase = ''
> +      cd *snowsql-${version}-darwin_${arch}

```suggestion
      cd *snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}
```
