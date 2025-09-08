From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Mon, 08 Sep 2025 14:33:50 +0000
Message-ID: <375287.rc2330448412@nixpkgs.nixlore.dev>
In-Reply-To: <375287.rc2083746438@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev> <375287.rc2083746438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#discussion_r2330448412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moondeck-buddy/package.nix b/pkgs/by-name/mo/moondeck-buddy/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ninja
> +    wrapQtAppsHook
> +  ];
> +
> +  postPatch = lib.optionalString useNixSteam ''
> +    substituteInPlace src/lib/os/linux/steamregistryobserver.cpp \
> +      --replace-fail /usr/bin/steam ${lib.getExe steam};
> +  '';

Should we just patch this to use steam from PATH instead?
