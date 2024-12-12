From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Thu, 12 Dec 2024 05:30:27 +0000
Message-ID: <363469.rc1881402859@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1881402859
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,94 @@
> [...]
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
>    postInstall = ''
> -    install -Dm444 NickvisionTubeConverter.Shared/Resources/org.nickvision.tubeconverter.svg -t $out/share/icons/hicolor/scalable/apps/
> -    install -Dm444 NickvisionTubeConverter.Shared/Resources/org.nickvision.tubeconverter-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps/
> -    install -Dm444 NickvisionTubeConverter.Shared/Linux/org.nickvision.tubeconverter.desktop.in -T $out/share/applications/org.nickvision.tubeconverter.desktop
> +    wrapProgram $out/bin/org.nickvision.tubeconverter \

```suggestion
    wrapProgram $out/bin/org.nickvision.tubeconverter \
      "''${makeWrapperArgs[@]}"
```
Pretty sure this isn't used automatically? But I could be wrong
