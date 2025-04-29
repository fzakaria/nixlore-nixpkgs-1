From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Tue, 29 Apr 2025 00:26:55 +0000
Message-ID: <402539.rc2065116855@nixpkgs.nixlore.dev>
In-Reply-To: <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev> <402539.patch.1d2776003776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#discussion_r2065116855
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcat/package.nix b/pkgs/by-name/mc/mcat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-pi/nts8YqXms5ps6bt+KQRh8twvk5qfkh5FF+/0tMOE=";
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/mcat --prefix PATH : ${lib.makeBinPath [ chromium ]}

seems to also need ffmpeg https://github.com/Skardyy/mcat#-dependencies
