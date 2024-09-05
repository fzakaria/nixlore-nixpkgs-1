From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: fix startup
Date: Thu, 05 Sep 2024 01:04:05 +0000
Message-ID: <339611.rc1744675071@nixpkgs.nixlore.dev>
In-Reply-To: <339611.patch.750a94a55122@nixpkgs.nixlore.dev>
References: <339611@nixpkgs.nixlore.dev> <339611.patch.750a94a55122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339611#discussion_r1744675071
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -61,6 +62,10 @@ python3Packages.buildPythonApplication rec {
>    ]
>    ++ lib.flatten (lib.attrValues optional-dependencies);
>  
> +  nativeBuildInputs = lib.optionals enableDbusUi [
> +    wrapGAppsHook
> +  ];

Also this will double-wrap, you need

```suggestion
  nativeBuildInputs = lib.optionals enableDbusUi [
    wrapGAppsHook3
  ];
  
  dontWrapGApps = true;
  makeWrapperArgs = [
    "\${gappsWrapperArgs[@]}"
  ];
```
