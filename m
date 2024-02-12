From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Mon, 12 Feb 2024 17:23:01 +0000
Message-ID: <276695.rc1486525563@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1486452677@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1486452677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1486525563
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -16,7 +28,48 @@ let
> [...]
> +      };
> +    };
> +
> +  extensions = import ./extensions-generated.nix { inherit mkAzExtension; };
> +
> +  extensionDir = stdenvNoCC.mkDerivation {
> +    name = "azure-cli-extensions";
> +    phases = [ "installPhase" ];

Ture, `dontUnpack = true` should work as well. Or should we just use `runCommand`? We don't really need anything from `mkDerivation` here, do we?
