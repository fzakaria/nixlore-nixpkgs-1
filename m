From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Thu, 24 Apr 2025 16:51:52 +0000
Message-ID: <400723.rc2058865481@nixpkgs.nixlore.dev>
In-Reply-To: <400723.patch.6c7a54dfa415@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev> <400723.patch.6c7a54dfa415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#discussion_r2058865481
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlv-app/package.nix b/pkgs/by-name/ml/mlv-app/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    libsForQt5.wrapQtAppsHook
> +    libsForQt5.qmake
> +  ];
> +  buildInputs = [
> +    libsForQt5.qtmultimedia
> +    libsForQt5.qtbase
> +    ffmpeg

The app assumes that `ffmpeg` is available on path so adding it to the build inputs is not enough, we need to patch it to use nix store path:
```nix

  postPatch = ''
    substituteInPlace platform/qt/MainWindow.cpp \
      --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
  '';
```
