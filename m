From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Tue, 28 May 2024 10:26:35 +0000
Message-ID: <315127.c2134875539@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2134875539
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11 log is not that interesting anymore, since we know that `glxinfo` installed with apt doesn't throw any errors, and it's not surprising anymore that running the AppImage works. So the issue must be with running Nix installed apps on non-NixOS with OpenGL.

I think trying to run osu! with nixGL from the CLI rather than making a wrapper for it could be easier to just get it work (and when it works you can write a wrapper for it).

Go into a shell with nixGL, glxinfo and osu!, (save the text below into a `flake.nix` file, then run `nix develop`):
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nixGL.url = "github:nix-community/nixGL";
  };

  outputs = inputs: with inputs;
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ nixGL.overlay ];
          config.allowUnfree = true;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            glxinfo
            osu-lazer-bin

            nixgl.auto.nixGLNvidia
            nixgl.auto.nixGLNvidiaBumblebee
            nixgl.nixGLIntel
            nixgl.nixGLMesa
            # add more nixgl packages here to experiment with
          ];
        };
      }
    );
}
```
In this shell, try to get `glxinfo` working, for example try `nixGLIntel glxinfo`, `nixGLMesa glxinfo`...
Also try [nixGL Bumblebee](https://github.com/nix-community/nixGL?tab=readme-ov-file#opengl---hybrid-intel--nvidia-laptop) since you use multiple GPUs.
