From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.moveline-nvim: init at 2023.06.06
Date: Sat, 24 Aug 2024 23:25:46 +0000
Message-ID: <330224.rc1730171534@nixpkgs.nixlore.dev>
In-Reply-To: <330224.patch.f6be3f0973d3@nixpkgs.nixlore.dev>
References: <330224@nixpkgs.nixlore.dev> <330224.patch.f6be3f0973d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330224#discussion_r1730171534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1083,6 +1083,35 @@
> [...]
> +      pname = "moveline-lib";
> +      version = "2024-07-25";
> +      cargoHash = "sha256-e9QB4Rfm+tFNrLAHN/nYUQ5PiTET8knQQIQkMH3UFkU=";
> +    };
> +  in buildVimPlugin {
> +    inherit src;
> +    pname = "moveline-nvim";
> +    version = "2023-06-06";

```suggestion
    };
    
    version = "2024-07-25";

    moveline-lib = rustPlatform.buildRustPackage {
      inherit src version;
      pname = "moveline-lib";
      cargoHash = "sha256-e9QB4Rfm+tFNrLAHN/nYUQ5PiTET8knQQIQkMH3UFkU=";
    };
  in buildVimPlugin {
    inherit src version;
    pname = "moveline-nvim";
```
