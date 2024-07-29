From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 29 Jul 2024 16:04:31 +0000
Message-ID: <310474.rc1695492433@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1695492433
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +      cp "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" "$out/opt/todesk/bin/libappindicator3.so.1"
> +      mv "$out/opt/todesk/bin" "$out/lib"
> +      cp -r "$out/lib" "$out/bin"
> +      mkdir "$out/opt/todesk/config"
> +      mkdir "$out/opt/todesk/bin"
> +      chmod +x "$out/lib/libappindicator3.so.1"
> +      mkdir "$out/share"
> +      mkdir "$out/share/applications"

```suggestion
      mkdir -p "$out/share/applications"
```
