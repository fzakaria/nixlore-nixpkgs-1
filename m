From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dbee: fix update script
Date: Tue, 06 May 2025 07:55:48 +0000
Message-ID: <404578.rc2074924782@nixpkgs.nixlore.dev>
In-Reply-To: <404578.patch.a190ba0c1eac@nixpkgs.nixlore.dev>
References: <404578@nixpkgs.nixlore.dev> <404578.patch.a190ba0c1eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404578#discussion_r2074924782
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
> @@ -21,7 +21,8 @@ let
>      pname = "dbee-bin";
>      inherit version;
>  
> -    src = "${src}/dbee";
> +    inherit src;
> +    sourceRoot = "dbee";

The update script gave

```
nix_update.errors.UpdateError: Could not find a url in the derivations src attribute
```
