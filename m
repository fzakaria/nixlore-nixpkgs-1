From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 08 Sep 2024 18:50:39 +0000
Message-ID: <339921.rc1749324962@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1749322808@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1749322808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1749324962
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -152,6 +152,18 @@
> [...]
> +    dependencies = with self; [
> +      copilot-lua
> +      dressing-nvim
> +      img-clip-nvim
> +      nvim-web-devicons
> +      nui-nvim
> +      plenary-nvim
> +      render-markdown

According to
https://github.com/yetone/avante.nvim/blob/7532e590d28c6fffe88aa17ba6689c4ec8fec8ba/README.md
these should be optional:
```
copilot-lua
img-clip-nvim
nvim-web-devicons
render-markdown
```

But i get an error on nvim startup if img-clip-nvim is not installed.

I guess we can remove the other three.
We don't have a mechanism for specifying optional dependencies, right?
