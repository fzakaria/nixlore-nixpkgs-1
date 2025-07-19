From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Sat, 19 Jul 2025 11:22:47 +0000
Message-ID: <380249.c3092296031@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-3092296031
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Setting DISABLE_LOGIN as a build variable instead appears to have worked.

Can someone confirm whether the DISABLE_LOGIN environment variable works for them? I am testing it with the following container:

```nix
{ pkgs, ... }:
let
  # FIXME: https://github.com/NixOS/nixpkgs/pull/380249/files/453c3be35adc9161a4e1c9247a22a6f4bfdd6fb1#r2215773111
  umami = pkgs.umami.overrideAttrs (oldAttrs: {
    pnpmDeps = pkgs.pnpm.fetchDeps {
      inherit (oldAttrs)
        pname
        pnpmInstallFlags
        version
        src
        ;
      fetcherVersion = 2;
      hash = "sha256-GXDnLBfPN7eC1bg+dsCHf38U7oWt1P+MGWZyV/Hn3QM=";
    };
  });
in
pkgs.dockerTools.buildImage {
  name = "umami";
  fromImage = import ../base { inherit pkgs; };

  copyToRoot = pkgs.buildEnv {
    name = "root";
    paths = [ umami ];
    pathsToLink = [ "/bin" ];
  };

  config = {
    Entrypoint = [ "umami-server" ];
    Volumes = {
      "/var/lib/umami" = { };
    };
    WorkingDir = "/var/lib/umami";
    ExposedPorts = {
      "3000/tcp" = { };
    };
  };
}
```

```sh
nix build .#docker-umami
podman run --rm -it -p 3000:3000 --network umami -e DISABLE_LOGIN=1 -e DATABASE_URL=postgresql://umami:umami@postgres:5432/umami docker-archive:./result
```
