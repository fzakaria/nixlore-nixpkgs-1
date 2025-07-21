From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 21 Jul 2025 00:13:33 +0000
Message-ID: <327311.c3094891735@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-3094891735
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been putting off working on a [wrapper](https://codeberg.org/fumnanya/minifakeroot) around @Mic92's minifakeroot for around a month now and finally got it "finished" tonight...

...but there's (sort of) no need for that anymore since upstream's getting the crash fixed: https://salsa.debian.org/clint/fakeroot/-/merge_requests/34

i suppose it would make more sense to just apply the patch right now and remove it when the next release comes out.

it works for the "build a layered docker image on macOS" use case though:

```nix
# flake.nix

{
  description = "simple docker image with hello world";

  inputs = {
    # nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz";
    nixpkgs.url = "github:dibenzepin/nixpkgs/push-zwxyxtwoxktl"; # patched fakeroot
  };

  outputs =
    {
      nixpkgs,
      ...
    }:
    let
      forAllSystems =
        function:
        nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (
          system: function nixpkgs.legacyPackages.${system}
        );
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          crossPkgs = pkgs.pkgsCross.gnu64;
        in
        {
          hello = crossPkgs.dockerTools.buildImage {
            name = "hello-world";
            tag = "latest";
            config = {
              Cmd = [ "${crossPkgs.hello}/bin/hello" ];
            };
          };

          hello-layered = crossPkgs.dockerTools.buildLayeredImage {
            name = "hello-world-layered";
            tag = "latest";
            config = {
              Cmd = [ "${crossPkgs.hello}/bin/hello" ];
            };
          };

          hello-streamed = crossPkgs.dockerTools.streamLayeredImage {
            name = "hello-world-layered";
            tag = "latest";
            config = {
              Cmd = [ "${crossPkgs.hello}/bin/hello" ];
            };
          };
        }
      );
    };
}
```

(for some reason, it recompiles gcc, which results in this taking ~20 min)

```sh
$ nix build --verbose .#hello-layered
fetching path input 'path:/Users/fum/Downloads/docker-experiments'
these 11 derivations will be built:
  /nix/store/b0bng04z5dvgblbxvbdd517kfkim0aaq-x86_64-unknown-linux-gnu-gcc-14.3.0.drv
  /nix/store/hn6vbbn1bj1dnj3qcyzsl7jp9lq05g3y-x86_64-unknown-linux-gnu-gcc-wrapper-14.3.0.drv
  /nix/store/nlfkhsmv2x0ldkcs3jncq8lzc7dcq7j1-stdenv-darwin.drv
  /nix/store/432by9lkfy8ac4wm80w32rfb5z7qjhkf-bash-x86_64-unknown-linux-gnu-5.2p37.drv
  /nix/store/3mqdqm344lka8hbgj9rda9skv9dlmj7c-make-shell-wrapper-hook.drv
  /nix/store/xgcrq9dkq3kdd70si0627i8gv7lf172i-hello-x86_64-unknown-linux-gnu-2.12.2.drv
  /nix/store/6mg6jaz5ml8jmhiadmffd43s27c0bba6-hello-world-layered-base.json.drv
  /nix/store/jbmfywnqd0ghpg2rc8pa5j8rmgwg25c3-docker-layers.drv
  /nix/store/xrylgb3q0ayxprdhv16870xdk45h9d8h-hello-world-layered-conf.json.drv
  /nix/store/l9cv09b67ccfm777rxr23lf28jrhhgnp-stream-hello-world-layered.drv
  /nix/store/fd2m7lxgy3z0b9wz4sfgnhidvv7iw1aj-hello-world-layered.tar.gz.drv
building '/nix/store/b0bng04z5dvgblbxvbdd517kfkim0aaq-x86_64-unknown-linux-gnu-gcc-14.3.0.drv'...
building '/nix/store/hn6vbbn1bj1dnj3qcyzsl7jp9lq05g3y-x86_64-unknown-linux-gnu-gcc-wrapper-14.3.0.drv'...
building '/nix/store/nlfkhsmv2x0ldkcs3jncq8lzc7dcq7j1-stdenv-darwin.drv'...
building '/nix/store/432by9lkfy8ac4wm80w32rfb5z7qjhkf-bash-x86_64-unknown-linux-gnu-5.2p37.drv'...
building '/nix/store/xgcrq9dkq3kdd70si0627i8gv7lf172i-hello-x86_64-unknown-linux-gnu-2.12.2.drv'...
building '/nix/store/6mg6jaz5ml8jmhiadmffd43s27c0bba6-hello-world-layered-base.json.drv'...
building '/nix/store/jbmfywnqd0ghpg2rc8pa5j8rmgwg25c3-docker-layers.drv'...
building '/nix/store/xrylgb3q0ayxprdhv16870xdk45h9d8h-hello-world-layered-conf.json.drv'...
building '/nix/store/3mqdqm344lka8hbgj9rda9skv9dlmj7c-make-shell-wrapper-hook.drv'...
building '/nix/store/l9cv09b67ccfm777rxr23lf28jrhhgnp-stream-hello-world-layered.drv'...
building '/nix/store/fd2m7lxgy3z0b9wz4sfgnhidvv7iw1aj-hello-world-layered.tar.gz.drv'...

$ docker run --rm hello-world-layered:latest
WARNING: The requested image's platform (linux/amd64) does not match the detected host platform (linux/arm64/v8) and no specific platform was requested
Hello, world!
```
