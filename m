From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 29 Dec 2023 11:48:44 +0000
Message-ID: <277459.rc1438169085@nixpkgs.nixlore.dev>
In-Reply-To: <277459.r1798854184@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.r1798854184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438169085
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    cp target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/bin/treedome $out/bin/treedome
> +    cp -R target/release/bundle/deb/treedome_0.0.0_amd64/data/usr/share/** $out/share/
> +
> +    runHook postInstall
> +  '';
> +
> +  # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
> +  postInstall = ''

```suggestion
  postFixup = ''
```
