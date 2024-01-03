From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Wed, 03 Jan 2024 17:40:07 +0000
Message-ID: <278108.rc1440721310@nixpkgs.nixlore.dev>
In-Reply-To: <278108.rc1439067114@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.rc1439067114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1440721310
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/lunacy.desktop \
> +      --replace "Exec=/opt/icons8/lunacy/Lunacy" "Exec=lunacy" \
> +      --replace "Icon=/opt/icons8/lunacy/Assets/LunacyLogo.png" "Icon=lunacy"
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/lib/lunacy/Lunacy $out/bin/lunacy \

Okay yeah I can see that for the `repo` attribute since overriding the `pname` would break the source pull itself. ~~Though, if I were to override the `pname` as a user, I would personally want the name of the binary to change as well. But yeah, this is also up for debate.~~

Edit: Since `mainProgram` points to the main "binary" of the package, overriding `pname` could break some script that depends on `meta.mainProgram` to determine the binary. So this should also remain static.
