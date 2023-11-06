From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokey: 0.95.10 -> 0.96.0
Date: Mon, 06 Nov 2023 08:03:35 +0000
Message-ID: <265439.rc1382899835@nixpkgs.nixlore.dev>
In-Reply-To: <265439.patch.b19deb31c377@nixpkgs.nixlore.dev>
References: <265439@nixpkgs.nixlore.dev> <265439.patch.b19deb31c377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265439#discussion_r1382899835
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/autokey/default.nix b/pkgs/applications/office/autokey/default.nix
> @@ -28,15 +30,24 @@ python3Packages.buildPythonApplication rec {
> [...]
>      pygobject3
> +    packaging
>    ];
>  
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(''${gappsWrapperArgs[@]} --prefix PATH : ${ lib.makeBinPath buildInputs })

Don't wrap with all buildInputs to avoid unnecessary runtime deps
