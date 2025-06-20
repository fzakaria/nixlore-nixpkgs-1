From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gaphor:_3.0.0_=E2=86=92_3.1.0;_overhaul_derivat?= =?utf-8?q?ion_builder?=
Date: Fri, 20 Jun 2025 17:43:20 +0000
Message-ID: <418335.rc2159439919@nixpkgs.nixlore.dev>
In-Reply-To: <418335.rc2158245703@nixpkgs.nixlore.dev>
References: <418335@nixpkgs.nixlore.dev> <418335.rc2158245703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418335#discussion_r2159439919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    install -Dm644 data/org.gaphor.Gaphor.service -t $out/share/dbus-1/services/
> +    substituteInPlace $out/share/dbus-1/services/org.gaphor.Gaphor.service \
> +                      --replace-fail "Exec=/usr/bin/gaphor" "Exec=$out/bin/gaphor"
> +
> +    install -Dm644 data/org.gaphor.Gaphor.xml -t $out/share/mime/packages/
> +    install -Dm644 data/logos/gaphor-24x24.png -t $out/share/icons/hicolor/24x24/apps/
> +    install -Dm644 data/logos/gaphor-48x48.png -t $out/share/icons/hicolor/48x48/apps/

Fixed to match what Flathub uses[1].

- [1] https://github.com/flathub/org.gaphor.Gaphor/blob/master/org.gaphor.Gaphor.yaml
