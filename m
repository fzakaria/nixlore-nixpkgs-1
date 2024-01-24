From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Wed, 24 Jan 2024 09:12:48 +0000
Message-ID: <276695.rc1464567967@nixpkgs.nixlore.dev>
In-Reply-To: <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.patch.aacf05daec31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1464567967
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/default.nix b/pkgs/tools/admin/azure-cli/default.nix
> @@ -17,6 +21,47 @@ let
> [...]
> +        changelog = "https://github.com/Azure/azure-cli-extensions/blob/main/src/${pname}/HISTORY.rst";
> +        license = lib.licenses.mit;
> +      };
> +    };
> +
> +  extensions = import ./extensions.nix { inherit mkAzExtension; };
> +
> +  extensionDir = stdenv.mkDerivation {

I would use `stdenvNoCC` since no compilation is required here.
