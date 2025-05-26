From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-handler: init at 0.3.14
Date: Mon, 26 May 2025 09:15:35 +0000
Message-ID: <392888.rc2106908292@nixpkgs.nixlore.dev>
In-Reply-To: <392888.patch.2299924ea873@nixpkgs.nixlore.dev>
References: <392888@nixpkgs.nixlore.dev> <392888.patch.2299924ea873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392888#discussion_r2106908292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-QqglGTXUBdClphZYBmxjbw5qJXDPQasR99H3n+5BIRw=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-GiGQkEMPzoepjBbGXo2aFjV/pyn+BvToLDNSlASNcnM=";
> +
> +  buildInputs = [ mpv ];

```suggestion
  buildInputs = [ mpv-unwrapped ];
```

If it doesn't require mpv binary, otherwise

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];

  postFixup = ''
    wrapProgram $out/bin/mpv-handler \
      --prefix PATH : ${lib.makeBinPath [ mpv ]}
  '';
```
