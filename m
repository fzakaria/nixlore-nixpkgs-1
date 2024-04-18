From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server: add util-linux to PATH and replace python3.pkgs by python3Packages
Date: Thu, 18 Apr 2024 11:16:03 +0000
Message-ID: <303472.rc1570514752@nixpkgs.nixlore.dev>
In-Reply-To: <303472.rc1570497925@nixpkgs.nixlore.dev>
References: <303472@nixpkgs.nixlore.dev> <303472.rc1570497925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303472#discussion_r1570514752
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
> @@ -51,7 +55,11 @@ python3.pkgs.buildPythonApplication {
>      importlib-resources
>    ];
>  
> -  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
> +  postInstall = ''
> +    # util-linux (script program) is required for Docker support
> +    wrapProgram $out/bin/gns3server \

Ah yes indeed, thanks for the review :)

I didn't know about these double wrapped issues: https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-common-issues-double-wrapped
