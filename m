From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: fix build
Date: Fri, 27 Oct 2023 13:41:48 +0000
Message-ID: <263371.rc1374605414@nixpkgs.nixlore.dev>
In-Reply-To: <263371.patch.3d01ede5bc65@nixpkgs.nixlore.dev>
References: <263371@nixpkgs.nixlore.dev> <263371.patch.3d01ede5bc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263371#discussion_r1374605414
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mytetra/default.nix b/pkgs/applications/office/mytetra/default.nix
> @@ -23,6 +23,9 @@ mkDerivation rec {
>  
>      substituteInPlace app/src/views/mainWindow/MainWindow.cpp \
>        --replace ":/resource/pic/logo.svg" "$out/share/icons/hicolor/48x48/apps/mytetra.png"
> +
> +    substituteInPlace thirdParty/mimetex/mimetex.c \

Link to upstream issue https://github.com/xintrea/mytetra_dev/issues/164

```suggestion
    # https://github.com/xintrea/mytetra_dev/issues/164
    substituteInPlace thirdParty/mimetex/mimetex.c \
```
