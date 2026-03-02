From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 02 Mar 2026 05:47:05 +0000
Message-ID: <385735.rc2870617348@nixpkgs.nixlore.dev>
In-Reply-To: <385735.patch.ee699dad3a2b@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev> <385735.patch.ee699dad3a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735#discussion_r2870617348
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace linux/my_application.cc \
> +      --replace-fail "images/icon.ico" "$out/app/pathplanner/data/flutter_assets/images/icon.ico"
> +  '';
> +
> +  postInstall = ''
> +    install -Dm0644 $out/app/pathplanner/data/flutter_assets/images/icon.png $out/share/icons/pathplanner.png

```suggestion
    install -Dm0644 $out/app/pathplanner/data/flutter_assets/images/icon.png $out/share/icons/hicolor/512x512/apps/pathplanner.png
```

freedesktop specification
