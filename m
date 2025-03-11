From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mochi: init at 1.18.7
Date: Tue, 11 Mar 2025 07:17:18 +0000
Message-ID: <386106.rc1988553681@nixpkgs.nixlore.dev>
In-Reply-To: <386106.patch.3b5a74d614d4@nixpkgs.nixlore.dev>
References: <386106@nixpkgs.nixlore.dev> <386106.patch.3b5a74d614d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386106#discussion_r1988553681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    changelog = "https://mochi.cards/changelog.html";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ poopsicles ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };
> +in
> +if stdenvNoCC.hostPlatform.isDarwin then darwin else darwin

```suggestion
if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
```
Typo?
