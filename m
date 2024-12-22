From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 22 Dec 2024 19:28:43 +0000
Message-ID: <309327.rc1895032993@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1895030157@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1895030157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1895032993
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +      lua-subprocess
> +      nfd
> +    ];
> +
> +  # When installing Everest, Olympus uses MiniInstaller, which is dynamically linked.
> +  miniinstaller-fhs = buildFHSEnv {
> +    pname = "olympus-miniinstaller-fhs";
> +    meta.mainProgram = "${miniinstaller-fhs.pname}"; # so lib.getExe works

Yes, only `pname` and `version`, after you rebase onto master.
