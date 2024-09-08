From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 12:27:16 +0000
Message-ID: <276662.rc1749214492@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749202471@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749202471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749214492
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -52,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    strictDeps = true;
>  
> +  postInstall = ''
> +    substituteInPlace $out/${python3.sitePackages}/bytesize/bytesize.py \
> +      --replace 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
> +  '';
> +
> +  pythonImportsCheck = [ "bytesize" ];

How do I reproduce this, please? For me, `nix-build -A libbytesize` succeeds with:

```
...
gzipping man pages under /nix/store/8jh4iw2z6j4hbns3f775iif3rrha7qis-libbytesize-2.11-man/share/man/
patching script interpreter paths in /nix/store/8jh4iw2z6j4hbns3f775iif3rrha7qis-libbytesize-2.11-man
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: bytesize
/nix/store/a3v6bdqryzh58zsbfxbypw1ccyy84i8l-libbytesize-2.11
```

The store path seems to be different, too.

Edit: found it, happens with e.g. `nix-build -A python311Packages.bytesize`.
