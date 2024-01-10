From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.12.1 -> 2024.1.0
Date: Wed, 10 Jan 2024 19:19:17 +0000
Message-ID: <280071.rc1447843668@nixpkgs.nixlore.dev>
In-Reply-To: <280071.rc1447772201@nixpkgs.nixlore.dev>
References: <280071@nixpkgs.nixlore.dev> <280071.rc1447772201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280071#discussion_r1447843668
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -30,30 +29,25 @@ let
> [...]
> -    (fetchpatch2 {
> -      # https://github.com/bitwarden/clients/issues/6812#issuecomment-1806830091
> -      url = "https://github.com/solopasha/bitwarden_flatpak/raw/daec07b067b9cec5e260b44a53216fc65866ba1d/wayland-clipboard.patch";
> -      hash = "sha256-hcaRa9Nl7MYaTNwmB5Qdm65Mtufv3z+IPwLDPiO3pcw=";
> -    })
> -    # Workaround Electron 25 EOL and 26 has https://github.com/bitwarden/clients/issues/6560
> -    ./electron-27.patch
> +    ./wayland-clipboard.patch # https://github.com/bitwarden/clients/pull/7508

Actually, yes. That one fortunately applies cleanly (I originally did this before making the upstream PR). Updated.
