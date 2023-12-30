From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Traefik plugins do not work
Date: Sat, 30 Dec 2023 23:58:52 +0000
Message-ID: <265496.c1872628881@nixpkgs.nixlore.dev>
In-Reply-To: <265496@nixpkgs.nixlore.dev>
References: <265496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265496#issuecomment-1872628881
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is actually an issue with traefik plugins on nixos and this is how i fixed it if anyone is interested:

1. Overlay the traefik package to include your desired plugins next to the traefik executable binary. The paths need to match [traefik instructions for local plugins](https://github.com/traefik/plugindemo#local-mode)
```nix
# traefik-overlay-with-plugins.nix
# import it into `nixpkgs.overlays = [ ... ]`

final: prev: {
  traefik = prev.traefik.overrideAttrs (oldAttrs: {
    postInstall = oldAttrs.postInstall or ''
      mkdir -p $out/bin/plugins-local/src/github.com/Amadeus331/
      cp -r ${
        prev.fetchFromGitHub {
          owner = "Amadeus331";
          repo = "cloudflarewarp";
          rev = "d48521728cfb97c59d14dc2958d99c8949e2beba";
          sha256 = "sha256-vIWHWwsXSuuETUerOBLxzHWkx1Q0Onw4SgvOw4GCCck=";
        }
      } $out/bin/plugins-local/src/github.com/Amadeus331/cloudflarewarp
    '';
  });
}
```
2. Add WorkingDirectory to the systemd service that is defined in the traefik module, so that traefik finds our plugins from previous step
```nix
  services.traefik = { enable = true;  ... };
  systemd.services.traefik.serviceConfig.WorkingDirectory = "${config.services.traefik.package}/bin";
```
3. Use localPlugins instead of plugins in your traefik static config
```nix
services.traefik.staticConfigOptions = {
  experimental = {
    localPlugins = {
      cloudflarewarp = {
        modulename = "github.com/Amadeus331/cloudflarewarp";
        # local is without version
      };
    };
  };
}
```
