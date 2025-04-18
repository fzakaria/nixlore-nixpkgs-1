From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: add desktop file
Date: Fri, 18 Apr 2025 23:13:47 +0000
Message-ID: <399826.rc2051235418@nixpkgs.nixlore.dev>
In-Reply-To: <399826.patch.cff40eaf67b2@nixpkgs.nixlore.dev>
References: <399826@nixpkgs.nixlore.dev> <399826.patch.cff40eaf67b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399826#discussion_r2051235418
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
> @@ -78,9 +81,26 @@ buildGoModule rec {
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 build/bin/SatisfactoryModManager -t "$out/bin"
> +
> +    for i in 16 32 64 128 256 512; do
> +      install -D ./icons/''${i}x$i.png $out/share/icons/hicolor/''${i}x$i/apps/SatisfactoryModManager.png

```suggestion
      install -D ./icons/"$i"x"$i".png "$out"/share/icons/hicolor/"$i"x"$i"/apps/SatisfactoryModManager.png
```

This is just personal preference
