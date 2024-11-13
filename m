From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Wed, 13 Nov 2024 15:37:14 +0000
Message-ID: <355010.rc1840621698@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.d370af0785e6@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.d370af0785e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1840621698
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -60,6 +61,8 @@ let
>  
>    groupAccessAvailable = versionAtLeast postgresql.version "11.0";
>  
> +  extensionNames = map (extension: extension.pname) postgresql.installedExtensions;

Isn't `lib.getName` more appropriate here?
