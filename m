From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Mon, 01 Jul 2024 06:08:57 +0000
Message-ID: <318892.rc1660514647@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1660470684@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1660470684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1660514647
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -44,7 +44,7 @@
>  , statix
>  , stylish-haskell
>  , tabnine
> -, taskwarrior
> +, taskwarrior3

The change is not trivial either:

```
$ diff /nix/store/m99g4v6xj29yb8mgqkc7v90lcrbk26di-taskwarrior-3.0.2/share/vim-plugins/task/syntax/taskrc.vim /nix/store/p32chw38kv19i3lnx85fsxcalbjdd9yf-taskwarrior-2.6.2/share/vim-plugins/task/syntax/taskrc.vim | wc -l
58
```

The change may become bigger in the future, too.
