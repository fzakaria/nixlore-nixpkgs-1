From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 08:47:10 +0000
Message-ID: <424105.rc2200102186@nixpkgs.nixlore.dev>
In-Reply-To: <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200102186
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,445 @@
> [...]
> +          else
> +            "macosx-x86_64-server-release";
> +        aarch64-darwin =
> +          if featureVersion == "11" then
> +            "macosx-aarch64-normal-server-release"
> +          else
> +            "macosx-aarch64-server-release";
> +      };

How about:

```nix
let
  supportedSystems = [
    "x86_64-linux"
    "aarch64-linux"
    "x86_64-darwin"
    "aarch64-darwin"
  ];
in
buildConfigMap = lib.genAttrs supportedSystems (system:
  let
    parts = lib.strings.splitString "-" system;
    arch = lib.elemAt parts 0;
    os = lib.elemAt parts 1;

    osPrefix = {
      linux = "linux";
      darwin = "macosx";
    }.${os};

    normalPart = if featureVersion == "11" then "-normal" else "";
  in
    "${osPrefix}-${arch}${normalPart}-server-release"
);
```
