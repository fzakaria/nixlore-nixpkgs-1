From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:11:12 +0000
Message-ID: <530353.rc3406693379@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406693379
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612231112.zGPRgD_2pd1XtIsaZzXgH8ZCzk0i7vxOoKZOAHiAjbE@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    python3.pkgs.requests
> +    python3.pkgs.packaging
> +    python3.pkgs.pyalsaaudio
> +    python3.pkgs.graphviz
> +    python3.pkgs.jack-client
> +  ];
> +
> +  dontWrapQtApps = true;

I don't think you'd have to disable `wrapQtAppsHook` if you can set `qtWrapperArgs`.

NB: if you also set `__structuredAttrs = true;` as suggested above, you'd have to set `qtWrapperArgs` as an array, like `[ "--prefix" "PATH" ":" (lib.makeBinPath [ x y z ]) ]`
