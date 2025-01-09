From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Thu, 09 Jan 2025 22:44:34 +0000
Message-ID: <303865.rc1909552231@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1909440806@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1909440806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1909552231
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      }
> +    )
> +  '';
> +
> +  postInstall =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      icns2png -x build/resources/App.icns
> +      for f in App_*x32.png; do

It looks like the command was silently failing, since I needed to use the `build/resources/app/App.icns`
(why does the command silently fail...)

After fixing that, running `ls *.png` gives this:
```
App_128x128x32.png  App_32x32x32.png    App_64x64x32.png
App_256x256x32.png  App_512x512x32.png
```

pretty weird format, so I'll write a comment explaining the format
