From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Midisnoop
Date: Thu, 03 Jul 2025 06:43:53 +0000
Message-ID: <421914.rc2181985983@nixpkgs.nixlore.dev>
In-Reply-To: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev> <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914#discussion_r2181985983
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    # Add #include <QObject> to engine.h at the very beginning of the file.
> +    # This is critical for Q_OBJECT and other Qt macros to be defined correctly.
> +    sed -i '1i#include <QObject>' src/engine.h
> +
> +    # Fix the shebang of the Python script to use the Nix-provided python3
> +    echo "Fixing shebang for install/build-desktop-file..."
> +    sed -i "1s|.*|#!${pkgs.python3}/bin/python3|" install/build-desktop-file

`patchShebangs` already exists and is described in the manual (if only you read it)
