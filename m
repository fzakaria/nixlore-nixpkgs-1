From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hl-log-viewer: init at 0.30.3
Date: Sun, 23 Feb 2025 19:19:59 +0000
Message-ID: <375147.rc1966861872@nixpkgs.nixlore.dev>
In-Reply-To: <375147.patch.5af070ed4235@nixpkgs.nixlore.dev>
References: <375147@nixpkgs.nixlore.dev> <375147.patch.5af070ed4235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375147#discussion_r1966861872
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hl-log-viewer/package.nix b/pkgs/by-name/hl/hl-log-viewer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/hl";
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Remove with lib; it increases eval times
