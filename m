From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Fri, 20 Jun 2025 17:46:49 +0000
Message-ID: <418335.rc2159443780@nixpkgs.nixlore.dev>
In-Reply-To: <418335.rc2158244202@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev> <418335.rc2158244202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#discussion_r2159443780
X-GitHub-Login: ghost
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

Removed. I'm going to shelve that PR in my notes now. 

And speaking of PRs, I want to raise the issue of using the meson build-system since that's been the de-facto norm for Adwaita applications.
