From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Tue, 07 May 2024 19:33:58 +0000
Message-ID: <309886.rc1592968389@nixpkgs.nixlore.dev>
In-Reply-To: <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.patch.022ab91f56c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1592968389
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      };
> +      aarch-64-linux = {
> +        name = "BombSquad_Linux_Arm64";
> +        sha1 = "7ba2266da8482b4609f3e1f7f37aa12de58fcf66";
> +      };
> +    }
> +    .${stdenv.system}
> +    or (throw "${stdenv.system} is unsupported.");

```suggestion
  stdenv,
  targetPlatform,
  fetchurl,
  python312,
  SDL2,
  libvorbis,
  openal,
  libgcc,
  commandLineArgs ? "",
  makeWrapper,
  makeDesktopItem,
  autoPatchelfHook,
}: let
  archive =
    {
      x86_64-linux = {
        name = "BombSquad_Linux_x86_64";
        sha1 = "047df21e523e4929e89a5e1836b3b8a57f7779ba";
      };
      aarch-64-linux = {
        name = "BombSquad_Linux_Arm64";
        sha1 = "7ba2266da8482b4609f3e1f7f37aa12de58fcf66";
      };
    }
    .${targetPlatform.system}
    or (throw "${targetPlatform.system} is unsupported.");
```

Please use `targetPlatform.system` 

`stdenv.system` refers only to the build system's architecture, while `targetPlatform.system` specifies the architecture the package will run on
