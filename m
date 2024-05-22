From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Wed, 22 May 2024 10:32:32 +0000
Message-ID: <310474.rc1609716283@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1609716283
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    mkdir -p "$out"
> +    cp -r todesk-src/* "$out"
> +    mkdir "$out/share"
> +    mkdir "$out/share/applications"
> +    mv $out/usr/share/applications/todesk.desktop $out/share/applications
> +     substituteInPlace "$out/share/applications/todesk.desktop" \
> +      --replace '/opt/todesk' \
> +        "$out/opt/todesk"

```suggestion
   substituteInPlace "$out/share/applications/todesk.desktop" \
    --replace-final '/opt/todesk' "$out/opt/todesk"
```
