From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Fri, 20 Jun 2025 07:28:59 +0000
Message-ID: <418335.rc2158244202@nixpkgs.nixlore.dev>
In-Reply-To: <418335.patch.ee4b8baf8b58@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev> <418335.patch.ee4b8baf8b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#discussion_r2158244202
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 data/org.gaphor.Gaphor.appdata.xml -t $out/share/metainfo/
> +
> +    install -Dm644 data/org.gaphor.Gaphor.desktop -t $out/share/applications/
> +    substituteInPlace $out/share/applications/org.gaphor.Gaphor.desktop \
> +                      --replace-fail "Exec=gaphor" "Exec=$out/bin/gaphor"

Don't.

https://github.com/NixOS/nixpkgs/issues/308324
