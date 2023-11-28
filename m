From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: fix build; switch from qt5 to qt6
Date: Tue, 28 Nov 2023 23:22:44 +0000
Message-ID: <268874.rc1408532124@nixpkgs.nixlore.dev>
In-Reply-To: <268874.patch.e0a6355d722e@nixpkgs.nixlore.dev>
References: <268874@nixpkgs.nixlore.dev> <268874.patch.e0a6355d722e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268874#discussion_r1408532124
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -54,10 +89,13 @@ let cutter = mkDerivation rec {
> [...]
> +    # see https://github.com/rizinorg/cutter/issues/3188
> +    broken = stdenv.isDarwin;
>      description = "Free and Open Source Reverse Engineering Platform powered by rizin";
>      homepage = src.meta.homepage;
>      license = licenses.gpl3;
>      mainProgram = "cutter";
>      maintainers = with maintainers; [ mic92 dtzWill ];
> +    inherit (rizin) platforms;

```suggestion
    inherit (rizin.meta) platforms;
```

Eval fix
