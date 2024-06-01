From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-nova: init at 1.2.0
Date: Sat, 01 Jun 2024 18:10:40 +0000
Message-ID: <316457.rc1623260425@nixpkgs.nixlore.dev>
In-Reply-To: <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
References: <316457@nixpkgs.nixlore.dev> <316457.patch.0a32172a2255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316457#discussion_r1623260425
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -818,4 +818,22 @@ in rec {
>        sha256 = "hRvkBf+YrWycecnDixAsD4CAHg3KsioomfJ/nLl5Zgs=";
>      };
>    };
> +
> +  tmux-nova = mkTmuxPlugin rec {
> +    pluginName = "tmux-nova";

It seems like nixpkgs looks for the file named after your package, i.e `tmux_nova.tmux`. 
You can specify a different file by setting:
```suggestion
    pluginName = "tmux-nova";
    rtpFilePath = "nova.tmux";
```
