From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vim: update example of package option
Date: Sat, 03 May 2025 20:23:45 +0000
Message-ID: <403998.rc2072460198@nixpkgs.nixlore.dev>
In-Reply-To: <403998.patch.540f8ca9e052@nixpkgs.nixlore.dev>
References: <403998@nixpkgs.nixlore.dev> <403998.patch.540f8ca9e052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403998#discussion_r2072460198
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -14,7 +14,7 @@ in
>  
>      defaultEditor = lib.mkEnableOption "vim as the default editor";
>  
> -    package = lib.mkPackageOption pkgs "vim" { example = "vim-full"; };
> +    package = lib.mkPackageOption pkgs "vim" { example = "pkgs.vim-full"; };

```suggestion
    package = lib.mkPackageOption pkgs "vim" { example = [ "vim-full" ]; };
```

This avoids duplicating `pkgs`. (This suggestions does not block merge of this PR.)
