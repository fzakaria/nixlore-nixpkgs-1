From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 24 Mar 2024 20:43:23 +0000
Message-ID: <276937.rc1536907615@nixpkgs.nixlore.dev>
In-Reply-To: <276937.rc1536906829@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.rc1536906829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1536907615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pyqt5
> +    pyyaml
> +    sip
> +    tkinter
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook qt5.wrapQtAppsHook ];

Correction, it's triple-wrapped due to the `buildPythonApplication`...

```nix
  dontWrapQtApps = true;
  dontWrapGApps = true;
  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" "\${gappsWrapperArgs[@]}"];
```
