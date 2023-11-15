From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-web: init at 0.1.0
Date: Wed, 15 Nov 2023 16:33:05 +0000
Message-ID: <267674.rc1394463330@nixpkgs.nixlore.dev>
In-Reply-To: <267674.patch.910346346995@nixpkgs.nixlore.dev>
References: <267674@nixpkgs.nixlore.dev> <267674.patch.910346346995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267674#discussion_r1394463330
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-web/package.nix b/pkgs/by-name/ni/nix-web/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace 'ExecStart=nix-web' "ExecStart=$out/bin/nix-web"
> +  '';
> +  postInstall = ''
> +    install -m 644 -D nix-web/nix-web.service $out/lib/systemd/system/nix-web.service
> +  '';
> +
> +  cargoBuildFlags = cargoFlags;
> +  cargoTestFlags = cargoFlags;

nit: Maybe `cargoFlags` could be set through `rec` since it's already enabled anyway?

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "nix-web";
  version = "0.1.0";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "gorgon";
    repo = "gorgon";
    rev = "nix-web-v${version}";
    hash = "sha256-+IDvoMRuMt1nS69yFhPPVs+s6Dj0dgXVdjjd9f3+spk=";
  };
  cargoHash = "sha256-uVBfIw++MRxgVAC+KzGVuMZra8oktUfHcZQk90FF1a8=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  postPatch = ''
    substituteInPlace nix-web/nix-web.service \
      --replace 'ExecStart=nix-web' "ExecStart=$out/bin/nix-web"
  '';
  postInstall = ''
    install -m 644 -D nix-web/nix-web.service $out/lib/systemd/system/nix-web.service
  '';

  cargoBuildFlags = [ "-p" "nix-web" ];
  cargoTestFlags = cargoBuildFlags;
```
