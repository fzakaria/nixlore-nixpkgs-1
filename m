From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixlet: init at 0.33.5
Date: Sat, 28 Sep 2024 01:23:30 +0000
Message-ID: <344798.rc1779331396@nixpkgs.nixlore.dev>
In-Reply-To: <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
References: <344798@nixpkgs.nixlore.dev> <344798.patch.1a2038b4483b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344798#discussion_r1779331396
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixlet/package.nix b/pkgs/by-name/pi/pixlet/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libwebp
> +  ];
> +
> +  # inject frontend build into go embed
> +  prePatch = ''
> +    rm -rf dist
> +    cp -r ${frontend} dist
> +  '';

```suggestion
  patchPhase = ''
    runHook prePatch
    
    rm -rf dist
    cp -r ${frontend} dist
    
    runHook postPatch
  '';
```
