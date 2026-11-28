From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: Improve meta.position accuracy
Date: Sat, 28 Nov 2026 13:34:44 +0000
Message-ID: <594068.rc4727218045@nixpkgs.nixlore.dev>
In-Reply-To: <594068.patch.4218c0ca143f@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.patch.4218c0ca143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4727218045
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128133444.YX9LtSF6VagDF-jJwYiTEBR3kW0pE3BAHyd9B6xwF7o@z>

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -66,27 +66,27 @@ stdenv.mkDerivation (
> [...]
> +          lgpl21Plus
> +          lgpl3Plus
> +        ];
> +        maintainers = with lib.maintainers; [
> +          nickcao
> +        ];
> +        platforms = lib.platforms.unix;
> +        position = "${pos.file}:${toString pos.line}";

I am not sure why you changed this; it worked fine before. Now, for `qt6.qt3d`, it points to this file
