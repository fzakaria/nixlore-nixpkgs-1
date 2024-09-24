From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Tue, 24 Sep 2024 06:15:30 +0000
Message-ID: <302442.rc1772691463@nixpkgs.nixlore.dev>
In-Reply-To: <302442.patch.be29b18ed2e3@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev> <302442.patch.be29b18ed2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#discussion_r1772691463
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1235,9 +1235,7 @@
>      dependencies = with self; [ plenary-nvim ];
>    };
>  
> -  neorg = super.neorg.overrideAttrs {
> -    dependencies = with self; [ plenary-nvim ];
> -  };
> +  neorg = neovimUtils.buildNeovimPlugin { luaAttr = "neorg"; };

```suggestion
  neorg = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.neorg; };
```

(might need a rebase)
