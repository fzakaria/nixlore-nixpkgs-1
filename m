From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6: build PyQT6.QtTextToSpeech
Date: Tue, 07 Oct 2025 17:59:09 +0000
Message-ID: <365415.rc2411467271@nixpkgs.nixlore.dev>
In-Reply-To: <365415.patch.a48ebe9adac3@nixpkgs.nixlore.dev>
References: <365415@nixpkgs.nixlore.dev> <365415.patch.a48ebe9adac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365415#discussion_r2411467271
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -105,7 +107,8 @@ buildPythonPackage rec {
>      ++ lib.optional withMultimedia qtmultimedia
>      ++ lib.optional withWebSockets qtwebsockets
>      ++ lib.optional withLocation qtlocation
> -    ++ lib.optional withSerialPort qtserialport;
> +    ++ lib.optional withSerialPort qtserialport
> +    ++ lib.optional withSpeech qt6.qtspeech;

qt6 prefix should be unneeded, you're in a `with qt6Packages;`


```suggestion
    ++ lib.optional withSpeech qtspeech;
```
