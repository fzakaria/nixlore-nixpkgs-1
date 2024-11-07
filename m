From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Thu, 07 Nov 2024 09:02:09 +0000
Message-ID: <276662.rc1832298124@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1832298124
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -52,6 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> +  postInstall = ''
> +    substituteInPlace $out/${python3Packages.python.sitePackages}/bytesize/bytesize.py \
> +      --replace 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"

```suggestion
      --replace-fail 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
```
