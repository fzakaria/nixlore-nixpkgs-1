From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jackbox-utility: init at 1.3.7+1
Date: Thu, 11 Apr 2024 17:23:53 +0000
Message-ID: <303197.rc1561360836@nixpkgs.nixlore.dev>
In-Reply-To: <303197.patch.62216206e36a@nixpkgs.nixlore.dev>
References: <303197@nixpkgs.nixlore.dev> <303197.patch.62216206e36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303197#discussion_r1561360836
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jackbox-utility/package.nix b/pkgs/by-name/ja/jackbox-utility/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mv $out/bin/JackboxUtility $out/bin/${pname}
> +    chmod +x $out/bin/${pname}
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    cat << EOF > $out/share/applications/${pname}.desktop

You can do this:

```nix
  desktopItems = [
    (makeDesktopItem {
      name = "JackboxUtility";
      exec = "jackbox-utility";
      comment = "An app to download patches and launch Jackbox games";
      desktopName = "JackboxUtility";
      categories = [ "Game" ];
    })
  ];
```

And add `copyDesktopItems` to `nativeBuildInuts`
