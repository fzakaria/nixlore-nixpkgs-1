From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtalarm: init at 2.5.1
Date: Fri, 06 Sep 2024 13:48:26 +0000
Message-ID: <337732.rc1747158581@nixpkgs.nixlore.dev>
In-Reply-To: <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
References: <337732@nixpkgs.nixlore.dev> <337732.patch.dc6dbca63899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337732#discussion_r1747158581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtalarm/package.nix b/pkgs/by-name/qt/qtalarm/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/icons/hicolor}
> +    mkdir -p $out/share/icons/hicolor/{48x48,24x24,16x16}/apps
> +    cp qtalarm $out/bin
> +    cp Icons/1349069370_Alarm_Clock.png $out/share/icons/hicolor/48x48/apps
> +    cp Icons/1349069370_Alarm_Clock24.png $out/share/icons/hicolor/24x24/apps
> +    cp Icons/1349069370_Alarm_Clock16.png $out/share/icons/hicolor/16x16/apps

```suggestion
    install -Dm755 qtalarm -t $out/bin
    install -Dm644 Icons/1349069370_Alarm_Clock.png $out/share/icons/hicolor/48x48/apps/qtalarm.png
    install -Dm644 Icons/1349069370_Alarm_Clock24.png $out/share/icons/hicolor/24x24/apps/qtalarm.png
    install -Dm644 Icons/1349069370_Alarm_Clock16.png $out/share/icons/hicolor/16x16/apps/qtalarm.png
```
