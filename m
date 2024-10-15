From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-sshfs-nvim: init at 2024-08-29
Date: Tue, 15 Oct 2024 22:08:46 +0000
Message-ID: <348018.rc1802072439@nixpkgs.nixlore.dev>
In-Reply-To: <348018.patch.c9cb1d918a4a@nixpkgs.nixlore.dev>
References: <348018@nixpkgs.nixlore.dev> <348018.patch.c9cb1d918a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348018#discussion_r1802072439
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1812,6 +1812,13 @@ in
>      nvimRequireCheck = "refactoring";
>    };
>  
> +  remote-sshfs-nvim = super.remote-sshfs-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      telescope-nvim
> +      plenary-nvim
> +    ];

You can add a build time check whether the plugin can be imported with lua `require`.

```suggestion
    ];
    
    nvimRequireCheck = "remote-sshfs";
```
