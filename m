From: "Cephian" <Cephian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: add explicit SSL cert path
Date: Mon, 15 Apr 2024 21:22:26 +0000
Message-ID: <304330.rc1566454361@nixpkgs.nixlore.dev>
In-Reply-To: <304330.rc1566424279@nixpkgs.nixlore.dev>
References: <304330@nixpkgs.nixlore.dev> <304330.rc1566424279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304330#discussion_r1566454361
X-GitHub-Login: Cephian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -63,6 +63,7 @@ let
>      targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile xcb-util-cursor-HEAD krb5 zstd ]);
>  
>      runScript = writeShellScript "anki-wrapper.sh" ''
> +      export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"

Thanks, just pushed this change + retested
