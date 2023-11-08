From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.molten-nvim: init at 2023-10-21
Date: Wed, 08 Nov 2023 07:13:00 +0000
Message-ID: <265423.rc1386107196@nixpkgs.nixlore.dev>
In-Reply-To: <265423.patch.601aa8677857@nixpkgs.nixlore.dev>
References: <265423@nixpkgs.nixlore.dev> <265423.patch.601aa8677857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265423#discussion_r1386107196
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -2077,12 +2099,12 @@
>    };
>    sql = buildGrammar {
>      language = "sql";
> -    version = "0.0.0+rev=caf2938";
> +    version = "0.0.0+rev=25be0b8";

this update introduces a segfault for me in sql treesitter 

```
 Storage: /var/lib/systemd/coredump/core.nvim.1001.61068abe6c0d4c6aa15c31767747dc7b.71136.1699427435000000.zst (present)
  Size on Disk: 1.5M
       Message: Process 71136 (nvim) of user 1001 dumped core.
                
                Module libstdc++.so.6 without build-id.
                Module sql.so without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libluajit-5.1.so.2 without build-id.
                Module libunibilium.so.4 without build-id.
                Module libtree-sitter.so.0 without build-id.
                Module libmsgpack-c.so.2 without build-id.
                Module libvterm.so.0 without build-id.
                Module libtermkey.so.1 without build-id.
                Module libluv.so.1 without build-id.

```
i'll try to follow up with upstream to see what happened
