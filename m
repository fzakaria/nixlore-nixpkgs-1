From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 26 Jun 2024 22:41:07 +0000
Message-ID: <272380.rc1655597342@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428608758@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1655597342
X-GitHub-Login: chayleaf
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

except pname/version
