From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diesel-cli-ext: fix package name
Date: Tue, 24 Oct 2023 01:41:03 +0000
Message-ID: <263007.rc1369454376@nixpkgs.nixlore.dev>
In-Reply-To: <263007.patch.efb11caae556@nixpkgs.nixlore.dev>
References: <263007@nixpkgs.nixlore.dev> <263007.patch.efb11caae556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263007#discussion_r1369454376
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-cli-ext/package.nix b/pkgs/by-name/di/diesel-cli-ext/package.nix
> @@ -4,7 +4,8 @@
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "diesel-cli-ext";
> +  name = "diesel-cli-ext";

Instead of setting `name`, set `meta.mainProgram` to fix the `nix run` issue.
