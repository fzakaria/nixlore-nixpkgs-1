From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:28:35 +0000
Message-ID: <272380.rc1428608758@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.e7aa9a3aebe3@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.e7aa9a3aebe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428608758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/mucommander/default.nix b/pkgs/applications/file-managers/mucommander/default.nix
> @@ -27,68 +26,19 @@ let
> [...]
> -        repositories {
> -          maven { url '${deps}' }
> -        }
> -      }
> -    }
> -  '';
> +stdenv.mkDerivation {
> +  inherit pname version src postPatch;

After this change we no longer need to keep them in the let in and inherit things here, we can just write them literal.
