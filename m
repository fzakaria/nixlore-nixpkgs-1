From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: 25.0.2 -> 25.0.4, improve update script
Date: Wed, 07 May 2025 11:14:06 +0000
Message-ID: <404824.rc2077391455@nixpkgs.nixlore.dev>
In-Reply-To: <404824.patch.4c8b59b663d8@nixpkgs.nixlore.dev>
References: <404824@nixpkgs.nixlore.dev> <404824.patch.4c8b59b663d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404824#discussion_r2077391455
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -63,7 +63,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    preInstall = ''
>      # most directories are for different architectures, only keep what we need
>      shopt -s extglob
> -    pushd ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Contents/Eclipse/"}plugins/com.sun.jna_5.15.0.v20240915-2000/com/sun/jna/
> +    pushd ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Contents/Eclipse/"}plugins/com.sun.jna_5.16.0.v20241222-1200/com/sun/jna/

```suggestion
    pushd ${lib.optionalString stdenvNoCC.hostPlatform.isDarwin "Contents/Eclipse/"}plugins/com.sun.jna_*/com/sun/jna/
```

If there isnt any other version of that plugin i prefer this instead of manually updating the path
