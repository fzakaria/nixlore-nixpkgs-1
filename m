From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 08:38:02 +0000
Message-ID: <310474.rc1687663952@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1687663952
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +        mkdir "$out/share/applications"
> +        mkdir "$out/share/icons"
> +        mv $out/usr/share/applications/todesk.desktop $out/share/applications
> +        cp -rf $out/usr/share/icons/* $out/share/icons
> +        substituteInPlace "$out/share/applications/todesk.desktop" \
> +          --replace '/opt/todesk' "$out/opt/todesk"
> +        substituteInPlace "$out/share/applications/todesk.desktop" \
> +          --replace "$out/opt/todesk/bin/ToDesk" "$out/opt/todesk/bin/ToDesk-Wrap"

```suggestion
          --replace-fail "$out/opt/todesk/bin/ToDesk" "$out/opt/todesk/bin/ToDesk-Wrap"
```
