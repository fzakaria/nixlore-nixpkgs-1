From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot: not available on darwin platform
Date: Tue, 27 Jan 2026 04:35:15 +0000
Message-ID: <419753.c3803069858@nixpkgs.nixlore.dev>
In-Reply-To: <419753@nixpkgs.nixlore.dev>
References: <419753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419753#issuecomment-3803069858
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... Would be happy to implement if it'd be satisfactory.

Here's the overlay I'm currently using, could be the basis for a proper package.
```nix
nixpkgs.overlays = [(final: prev: with pkgs; {
  godot = let
    version = "4.6";
    flavour = "stable";
    fullVersion = "${version}-${flavour}";
    name = "Godot_v${fullVersion}_macos.universal.zip";
  in stdenv.mkDerivation {
    inherit (prev.godot) pname;
    version = fullVersion;

    src = fetchurl {
      inherit name;
      url = "https://downloads.godotengine.org/?version=${version}&flavor=${flavour}&slug=macos.universal.zip&platform=macos.universal";
      hash = "sha256-/BXOtigEIPEXq072IzJlTbAIgHj67rkCXdgUJ2GF7Ts=";
    };
    man = null;
    nativeBuildInputs = [ unzip ];
    sourceRoot = ".";
    installPhase = ''
      runHook preInstall
      # unzip ${name}
      mkdir -p $out/Applications
      cp -R Godot.app $out/Applications
      runHook postInstall
    '';

    meta = prev.godot.meta // {
      platforms = lib.platforms.darwin;
    };
  };
})];
```
