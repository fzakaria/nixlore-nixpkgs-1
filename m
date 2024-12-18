From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Wed, 18 Dec 2024 16:52:13 +0000
Message-ID: <352162.rc1890554521@nixpkgs.nixlore.dev>
In-Reply-To: <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev> <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#discussion_r1890554521
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -81,46 +116,24 @@ mkDerivation rec {
> [...]
> -  preBuild = ''
> -    qmake CONFIG+="nofreeimage release" MEGA.pro
> -    pushd MEGASync
> -      lrelease MEGASync.pro
> -      DESKTOP_DESTDIR="$out" qmake PREFIX="$out" -o Makefile MEGASync.pro CONFIG+="nofreeimage release"
> -    popd
> +  postInstall = ''
> +    wrapProgram $out/bin/megasync --prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]}

```suggestion
  preFixup = ''
    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
```
I had another look and apparently the Qt wrapper already wraps the program. To avoid double wrapping we should only add our custom arguments to the Qt wrapper.
