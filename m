From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 05 Aug 2024 14:10:37 +0000
Message-ID: <310474.rc1704184375@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1704184375
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p "$out/lib"
> +      cp -r todesk-src/* "$out"
> +      cp "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1" "$out/opt/todesk/bin/libappindicator3.so.1"
> +      mv "$out/opt/todesk/bin" "$out/bin"
> +      cp "$out/bin/libmfx.so.1" "$out/lib" # These libraries doesn't find in nixpkgs but in $out/bin as well. I don't know why doesn't work.

```suggestion
      cp "$out/bin/libmfx.so.1" "$out/lib"
```
libraries are expected in `$out/lib` and not in `bin` 😉
