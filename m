From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Sat, 18 Jan 2025 14:37:28 +0000
Message-ID: <372943.rc1921079853@nixpkgs.nixlore.dev>
In-Reply-To: <372943.rc1920499015@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev> <372943.rc1920499015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#discussion_r1921079853
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/{Applications,bin}
> +    mv $out/uchmviewer.app $out/Applications
> +    ln -s $out/Applications/uchmviewer.app/Contents/MacOS/uchmviewer $out/bin/uchmviewer
> +  '';
> +

Ok fair, just get rid of `versionCheckHook`. Thanks for having tried.
