From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: override enabled tesseract languages with the in paperless configured ones
Date: Fri, 12 Apr 2024 09:25:09 +0000
Message-ID: <303388.rc1562294163@nixpkgs.nixlore.dev>
In-Reply-To: <303388.patch.b579dac4ed3d@nixpkgs.nixlore.dev>
References: <303388@nixpkgs.nixlore.dev> <303388.patch.b579dac4ed3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303388#discussion_r1562294163
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -37,17 +39,21 @@ let
> [...]
> +          src = fetchFromGitHub {
> +            owner = "encode";
> +            repo = "uvicorn";
> +            rev = "0.25.0";
> +            hash = "sha256-ng98DTw49zyFjrPnEwfnPfONyjKKZYuLl0qduxSppYk=";
> +          };
> +        });
> +      })

Should we perhaps switch the order, _just in case_ someone wants to override `uvicorn`?
