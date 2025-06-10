From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-handler: init at 0.3.14
Date: Tue, 10 Jun 2025 17:22:39 +0000
Message-ID: <392888.rc2138422371@nixpkgs.nixlore.dev>
In-Reply-To: <392888.patch.2299924ea873@nixpkgs.nixlore.dev>
References: <392888@nixpkgs.nixlore.dev> <392888.patch.2299924ea873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392888#discussion_r2138422371
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-GiGQkEMPzoepjBbGXo2aFjV/pyn+BvToLDNSlASNcnM=";
> +
> +  buildInputs = [ mpv ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    install -Dm644 share/linux/mpv-handler.desktop $out/share/applications/

```suggestion
    install -Dm644 share/linux/mpv-handler.desktop -t $out/share/applications/
```
