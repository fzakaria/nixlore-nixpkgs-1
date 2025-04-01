From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Tue, 01 Apr 2025 13:36:03 +0000
Message-ID: <391455.rc2022874393@nixpkgs.nixlore.dev>
In-Reply-To: <391455.rc2022230298@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.rc2022230298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2022874393
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    ./patches/fix-miniz-cmake-dirs.patch
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/vpkedit.desktop \
> +      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
> +    ln -sf "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
> +    ln -sf "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"

This seems to be the only way for settings to stick, because the program stores its configuration file in the same dir as the executable.
