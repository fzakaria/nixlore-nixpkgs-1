From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove explicit nvimRequireCheck
Date: Sat, 11 Jan 2025 12:35:40 +0000
Message-ID: <367801.rc1912008439@nixpkgs.nixlore.dev>
In-Reply-To: <367801.patch.3125697e8cc9@nixpkgs.nixlore.dev>
References: <367801@nixpkgs.nixlore.dev> <367801.patch.3125697e8cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367801#discussion_r1912008439
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -350,15 +333,15 @@ in
> [...]
>  
>    cmake-tools-nvim = super.cmake-tools-nvim.overrideAttrs {
>      dependencies = [ self.plenary-nvim ];
> -    nvimRequireCheck = "cmake-tools";
>    };
>  
>    cmd-parser-nvim = super.cmd-parser-nvim.overrideAttrs {
> +    # Has cmd-parser.init.test matched from lua/cmd-parser/init.test.lua

Maybe ignore all files that end in `.test.lua`? (Not a requirement, just a suggestion)
