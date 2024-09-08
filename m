From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 08 Sep 2024 18:32:05 +0000
Message-ID: <339921.rc1749320251@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1749317951@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1749317951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1749320251
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +vimUtils.buildVimPlugin {
> +  pname = "avante.nvim";
> +  inherit version src meta;
> +
> +  # The plugin expects the dynamic libraries to be under build/
> +  postInstall = ''
> +    mkdir -p $out/build
> +    ln -s ${avante-lib}/*.so $out/build

Is there a downside to using symlinks here?
I used them to avoid duplicating the *.so files in nix store, and I saw that quite a lot of other plugins also use symlinks.
