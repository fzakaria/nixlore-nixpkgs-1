From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Fri, 01 Dec 2023 10:46:21 +0000
Message-ID: <269358.rc1411926535@nixpkgs.nixlore.dev>
In-Reply-To: <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.patch.81e1f42ca5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1411926535
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    linien-client
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    wrapQtApp "$out/bin/linien"
> +  '';

Spare double wrapping:

```suggestion
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
```
